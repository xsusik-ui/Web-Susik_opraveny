function inicializujStav() {
    // 1. Obnovenie temy z localStorage
    const ulozenaTema = localStorage.getItem("tema");
    if (ulozenaTema === "dark") {
        document.body.classList.add("dark-mode");
    }

    const temaBtn = document.getElementById("temaBtn");
    if (temaBtn) {
        temaBtn.onclick = () => {
            document.body.classList.toggle("dark-mode");
            const jeTmavy = document.body.classList.contains("dark-mode");
            localStorage.setItem("tema", jeTmavy ? "dark" : "light");
        };
    }

    // 2. Overenie prihlasenia zo servera (HttpOnly cookie sa posle automaticky)
    const stavEl = document.getElementById("stavPrihlasenia");
    if (!stavEl) return;

    fetch("/api/me")
        .then(res => res.ok ? res.json() : null)
        .then(data => {
            if (data && data.prihlaseny) {
                stavEl.innerHTML = "Prihlaseny: ";
                const meno = document.createElement("strong");
                meno.textContent = data.pouzivatel.meno;
                stavEl.appendChild(meno);

                const odhlasitBtn = document.createElement("button");
                odhlasitBtn.textContent = "Odhlasit";
                odhlasitBtn.onclick = () => {
                    sessionStorage.removeItem("prihlasenyPouzivatel");
                    fetch("/api/odhlasenie", { method: "POST" })
                        .then(() => location.reload());
                };
                stavEl.appendChild(odhlasitBtn);
            } else {
                stavEl.innerHTML = `<a href="prihlasenie.html">Neprihlaseny</a>`;
            }
        });
}

document.addEventListener("DOMContentLoaded", function() {
    // Tema sa obnovi hned, aby stranka neblikla svetlou farbou
    if (localStorage.getItem("tema") === "dark") {
        document.body.classList.add("dark-mode");
    }

    fetch("topbar.html")
        .then(response => response.text())
        .then(data => {
            const topbarContainer = document.getElementById("topbar-container");
            if (topbarContainer) {
                topbarContainer.innerHTML = data;
            }
            // Topbar je uz v DOM, takze temaBtn a stavPrihlasenia existuju
            inicializujStav();
        })
        .catch(error => console.error("Chyba pri načítavaní topbaru:", error));

    const btnAlert = document.getElementById("btn-alert");
    if (btnAlert) {
        btnAlert.addEventListener("click", function() {
            alert("ERoRR : 404 - Stránka nenájdená(sranda)");
        });
    }
});
