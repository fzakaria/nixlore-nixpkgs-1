From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cups-idprt-{tspl, barcode, mt888, mt890, sp900}: init
Date: Thu, 09 May 2024 17:39:21 +0000
Message-ID: <308317.rc1595773532@nixpkgs.nixlore.dev>
In-Reply-To: <308317.r2048487003@nixpkgs.nixlore.dev>
References: <308317@nixpkgs.nixlore.dev> <308317.r2048487003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308317#discussion_r1595773532
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-idprt/package.nix b/pkgs/by-name/cu/cups-idprt/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    cp -r idprt_tspl_printer_linux_driver_v1.4.2/ppd/. $out/share/cups/model
> +    chmod +x $out/lib/cups/filter/*
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "CUPS Linux drivers for IDPRT thermal printers";
> +    maintainers = with lib.maintainers; [ pandapip1 ];

may you add `platforms` attribute?
