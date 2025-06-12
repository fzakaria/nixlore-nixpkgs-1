From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antifennel: init at 0.3.1
Date: Thu, 12 Jun 2025 04:19:59 +0000
Message-ID: <411023.rc2141683449@nixpkgs.nixlore.dev>
In-Reply-To: <411023.patch.509a0e8a81ce@nixpkgs.nixlore.dev>
References: <411023@nixpkgs.nixlore.dev> <411023.patch.509a0e8a81ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411023#discussion_r2141683449
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antifennel/package.nix b/pkgs/by-name/an/antifennel/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner = "~technomancy";
> +    repo = "antifennel";
> +    rev = "76b02c0252cfc8e2a56edea381f7f682b598ac37";
> +    hash = "sha256-6gt89ZNm91JrQo/4/0CQLpkc4xux5OGQWg87cju4vCQ=";
> +  };
> +  nativeBuildInputs = [ pandoc ];
> +  env.LUA = luapkgs.lua.interpreter;
> +  makeFlags = [ "PREFIX=$(out)" ];

https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#makeflags-var-stdenv-makeflags

^ I copy pasted from there. But placeholder "out" is better I agree as well
