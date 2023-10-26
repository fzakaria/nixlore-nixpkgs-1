From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asm-lsp: init at v0.4.2
Date: Thu, 26 Oct 2023 13:30:53 +0000
Message-ID: <262602.rc1373183468@nixpkgs.nixlore.dev>
In-Reply-To: <262602.patch.4e6f9775819f@nixpkgs.nixlore.dev>
References: <262602@nixpkgs.nixlore.dev> <262602.patch.4e6f9775819f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262602#discussion_r1373183468
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asm-lsp/package.nix b/pkgs/by-name/as/asm-lsp/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  cargoHash = "sha256-x8Cj39Wki+pdoNIO8QPGK29KFJrHtDMoZJIXFEldno0=";
> +
> +  meta = {
> +    description = "Language server for NASM/GAS/GO Assembly";
> +    homepage = "https://github.com/bergercookie/asm-lsp";
> +    license = lib.licenses.bsd2;
> +    maintainers = with lib.maintainers; [ NotAShelf ];
> +    mainProgram = "asm-lsp";

`pname` can be used here.
