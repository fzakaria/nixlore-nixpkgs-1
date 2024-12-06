From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-react: init at 0.15.0
Date: Fri, 06 Dec 2024 10:42:24 +0000
Message-ID: <361483.rc1873024819@nixpkgs.nixlore.dev>
In-Reply-To: <361483.rc1871390000@nixpkgs.nixlore.dev>
References: <361483@nixpkgs.nixlore.dev> <361483.rc1871390000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361483#discussion_r1873024819
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/reason-react/ppx.nix b/pkgs/development/ocaml-modules/reason-react/ppx.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  ppxlib,
> +}:
> +
> +let
> +  version = "0.15.0";
> +  minimalOCamlVersion = "4.14";
> +in

I'll move `minimalOCamlVersion` down, this was just a left-over from the previous reusage.
