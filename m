From: "mattkang" <mattkang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mdformat-wikilink: init at 0.2.0
Date: Fri, 09 Aug 2024 15:42:36 +0000
Message-ID: <331006.rc1711699462@nixpkgs.nixlore.dev>
In-Reply-To: <331006.rc1711695098@nixpkgs.nixlore.dev>
References: <331006@nixpkgs.nixlore.dev> <331006.rc1711695098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331006#discussion_r1711699462
X-GitHub-Login: mattkang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdformat-wikilink/default.nix b/pkgs/development/python-modules/mdformat-wikilink/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "mdformat_wikilink" ];
> +
> +  meta = with lib; {
> +    description = "mdformat plugin for ensuring that wiki-style links are preserved during formatting";

Happy to change. Not sure what style guide says on this. Notice there isn't really any consistency here: https://search.nixos.org/packages?query=mdformat

EDIT: Actually, I guess it's mostly "`Mdformat`"... some say "`An mdformat`"
