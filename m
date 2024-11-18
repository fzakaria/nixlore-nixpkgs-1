From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xtreemfs: fix, format
Date: Mon, 18 Nov 2024 18:31:46 +0000
Message-ID: <356725.rc1847071052@nixpkgs.nixlore.dev>
In-Reply-To: <356725.rc1846748901@nixpkgs.nixlore.dev>
References: <356725@nixpkgs.nixlore.dev> <356725.rc1846748901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356725#discussion_r1847071052
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/xtreemfs/default.nix b/pkgs/tools/filesystems/xtreemfs/default.nix
> @@ -29,8 +30,15 @@ stdenv.mkDerivation {
> [...]
> -  buildInputs = [ which attr ];
> +  nativeBuildInputs = [
> +    makeWrapper
> +    python3
> +    stripJavaArchivesHook
> +  ];
> +  buildInputs = [
> +    which

Done.
