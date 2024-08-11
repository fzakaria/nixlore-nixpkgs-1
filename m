From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ijq: 1.1.0 -> 1.1.1
Date: Sun, 11 Aug 2024 06:16:45 +0000
Message-ID: <333783.rc1712916306@nixpkgs.nixlore.dev>
In-Reply-To: <333783.patch.8fa374304f55@nixpkgs.nixlore.dev>
References: <333783@nixpkgs.nixlore.dev> <333783.patch.8fa374304f55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333783#discussion_r1712916306
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ij/ijq/package.nix b/pkgs/by-name/ij/ijq/package.nix
> @@ -1,21 +1,37 @@
> [...]
>  buildGoModule rec {
>    pname = "ijq";
> -  version = "1.1.0";
> +  version = "1.1.1";
>  
>    src = fetchFromSourcehut {
>      owner = "~gpanders";
>      repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
