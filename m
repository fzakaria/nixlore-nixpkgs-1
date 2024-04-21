From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stlink-tool: init at 0-unstable-2020-06-10
Date: Sun, 21 Apr 2024 11:47:51 +0000
Message-ID: <262387.rc1573724750@nixpkgs.nixlore.dev>
In-Reply-To: <262387.rc1369647724@nixpkgs.nixlore.dev>
References: <262387@nixpkgs.nixlore.dev> <262387.rc1369647724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262387#discussion_r1573724750
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stlink-tool/default.nix b/pkgs/development/tools/misc/stlink-tool/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "stlink-tool";
> +  version = "unstable-2023-10-20";
> +
> +  src = fetchFromGitHub {
> +    owner = "UweBonnes";
> +    repo = pname;
> +    rev = "3ab0b140561c18c6e51183877c849b7b8ca0319c";
> +    sha256 = "sha256-Wj72kHckxnox0kfqEZzE5zeSi8Bc+QSHPs4BtIf6RhE=";

Rebased of the original (non-fork) repo, so obsolete now.
