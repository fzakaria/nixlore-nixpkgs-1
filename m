From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mdformat-wikilink: init at 0.2.0
Date: Wed, 19 Feb 2025 03:16:04 +0000
Message-ID: <331006.rc1960889101@nixpkgs.nixlore.dev>
In-Reply-To: <331006.patch.0034d8f39325@nixpkgs.nixlore.dev>
References: <331006@nixpkgs.nixlore.dev> <331006.patch.0034d8f39325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331006#discussion_r1960889101
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdformat-wikilink/default.nix b/pkgs/development/python-modules/mdformat-wikilink/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pythonImportsCheck = [ "mdformat_wikilink" ];
> +
> +  meta = with lib; {
> +    description = "Mdformat plugin for ensuring that wiki-style links are preserved during formatting";
> +    homepage = "https://github.com/tmr232/mdformat-wikilink";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ mattkang ];
> +  };

No `with lib;` please. `maintainers` is fine to have `with lib.maintainers;`.
