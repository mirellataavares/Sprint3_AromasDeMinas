function abrirPagina(pagina) {
    // Esconde todas as páginas
    document.querySelectorAll('.page-view').forEach(secao => {
        secao.classList.remove('active-page');
    });

    // Remove destaque ativo de todos os links do menu
    document.querySelectorAll('.nav-links a').forEach(link => {
        link.classList.remove('active');
    });

    // Mostra a página escolhida e destaca o link no menu
    document.getElementById('pagina-' + pagina).classList.add('active-page');
    const linkAtivo = document.getElementById('menu-' + pagina);
    if (linkAtivo) {
        linkAtivo.classList.add('active');
    }

    // Volta para o topo da página
    window.scrollTo({ top: 0, behavior: 'smooth' });
}

// Atualiza o número na sacola
let totalSacola = 0;
function adicionarSacola() {
    totalSacola++;
    document.getElementById('sacola-contador').textContent = totalSacola;
}