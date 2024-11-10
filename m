From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-zhwiki: init at 20240909
Date: Sun, 10 Nov 2024 09:49:14 +0000
Message-ID: <354931.rc1835642756@nixpkgs.nixlore.dev>
In-Reply-To: <354931.patch.fd214590b6ac@nixpkgs.nixlore.dev>
References: <354931@nixpkgs.nixlore.dev> <354931.patch.fd214590b6ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354931#discussion_r1835642756
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-zhwiki/package.nix b/pkgs/by-name/ri/rime-zhwiki/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  stdenvNoCC,
> +  lib,
> +}:
> +stdenvNoCC.mkDerivation rec {
> +  pname = "rime-zhwiki";
> +  version = "20240426";
> +  src = fetchurl {
> +    url = "https://github.com/felixonmars/fcitx5-pinyin-zhwiki/releases/download/0.2.4/zhwiki-20240426.dict.yaml";

Newer versions are available.  This does not block the merge of this PR.
