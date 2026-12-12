From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub: init at 2.3.1
Date: Sat, 12 Dec 2026 11:43:08 +0000
Message-ID: <601219.rc4898339389@nixpkgs.nixlore.dev>
In-Reply-To: <601219.patch.df267b1a7e02@nixpkgs.nixlore.dev>
References: <601219@nixpkgs.nixlore.dev> <601219.patch.df267b1a7e02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601219#discussion_r4898339389
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212114308.yexpuZbjabpwHAQ1Lf50ZULOUaAhKNzGHhequVscMyI@z>

> diff --git a/pkgs/by-name/su/sub/package.nix b/pkgs/by-name/su/sub/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "sub";
> +  version = "2.3.1";
> +
> +  __structuredAttrs = true;

Would you please set `strictDeps = true;`?
