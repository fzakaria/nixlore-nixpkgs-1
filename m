From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antifennel: init at 0.3.1
Date: Thu, 12 Jun 2025 03:54:19 +0000
Message-ID: <411023.rc2141645100@nixpkgs.nixlore.dev>
In-Reply-To: <411023.rc2141625736@nixpkgs.nixlore.dev>
References: <411023@nixpkgs.nixlore.dev> <411023.rc2141625736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411023#discussion_r2141645100
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antifennel/package.nix b/pkgs/by-name/an/antifennel/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromSourcehut {
> +    owner = "~technomancy";
> +    repo = pname;
> +    rev = "76b02c0252cfc8e2a56edea381f7f682b598ac37";
> +    hash = "sha256-6gt89ZNm91JrQo/4/0CQLpkc4xux5OGQWg87cju4vCQ=";
> +  };
> +  nativeBuildInputs = [ pandoc ];
> +  LUA = luapkgs.lua.interpreter;

> Environment variables need to be placed in the `env`. `env.LUA = luapkgs.lua.interpreter;`

Huh.

Adding it directly also does though?

Confusing but alright.

I suppose I will need to look this up then.
