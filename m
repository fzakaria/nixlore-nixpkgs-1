From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outils: 0.10 -> 0.13
Date: Sat, 24 Feb 2024 22:50:59 +0000
Message-ID: <290945.rc1501709865@nixpkgs.nixlore.dev>
In-Reply-To: <290945.patch.9a2784c65292@nixpkgs.nixlore.dev>
References: <290945@nixpkgs.nixlore.dev> <290945.patch.9a2784c65292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290945#discussion_r1501709865
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/outils/default.nix b/pkgs/tools/misc/outils/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "outils";
> -  version = "0.10";
> +  version = "0.13";
>  
>    src = fetchFromGitHub {
>      owner = "leahneukirchen";
>      repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
