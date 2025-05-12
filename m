From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wfview: init at 2.10, {libsForQt5,kdePackages}.qcustomplot: init at 2.1.1
Date: Mon, 12 May 2025 12:43:36 +0000
Message-ID: <404699.rc2084593078@nixpkgs.nixlore.dev>
In-Reply-To: <404699.rc2083640386@nixpkgs.nixlore.dev>
References: <404699@nixpkgs.nixlore.dev> <404699.rc2083640386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404699#discussion_r2084593078
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qcustomplot/default.nix b/pkgs/development/libraries/qcustomplot/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://qtcustomplot.com/";
> +    description = "A Qt C++ widget for plotting and data visualization";
> +    license = licenses.gpl3;

Accrounding to debian, it should be gpl3Plus: https://metadata.ftp-master.debian.org/changelogs//main/q/qcustomplot/qcustomplot_2.1.0+dfsg1-3.1_copyright
