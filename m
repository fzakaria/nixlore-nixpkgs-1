From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wfview: init at 2.10, {libsForQt5,kdePackages}.qcustomplot: init at 2.1.1
Date: Wed, 14 May 2025 12:50:18 +0000
Message-ID: <404699.rc2088868215@nixpkgs.nixlore.dev>
In-Reply-To: <404699.patch.1a270ec36ca5@nixpkgs.nixlore.dev>
References: <404699@nixpkgs.nixlore.dev> <404699.patch.1a270ec36ca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404699#discussion_r2088868215
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qcustomplot/default.nix b/pkgs/development/libraries/qcustomplot/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://qtcustomplot.com/";
> +    description = "A Qt C++ widget for plotting and data visualization";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ Cryolitia ];

```suggestion
  meta = {
    homepage = "https://qtcustomplot.com/";
    description = "A Qt C++ widget for plotting and data visualization";
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.unix;
    maintainers = with lib.maintainers; [ Cryolitia ];
```
