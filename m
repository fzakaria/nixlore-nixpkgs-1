From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keydb: init at 6.3.4
Date: Thu, 11 Apr 2024 08:44:23 +0000
Message-ID: <301804.rc1560657883@nixpkgs.nixlore.dev>
In-Reply-To: <301804.rc1558892774@nixpkgs.nixlore.dev>
References: <301804@nixpkgs.nixlore.dev> <301804.rc1558892774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301804#discussion_r1560657883
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keydb/package.nix b/pkgs/by-name/ke/keydb/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-j6qgK6P3Fv+b6k9jwKQ5zW7XLkKbXXcmHKBCQYvwEIU=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace deps/lua/src/Makefile \
> +      --replace "ar rcu" "${stdenv.cc.targetPrefix}ar rcu"

my bad, i messed up the force push
