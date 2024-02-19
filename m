From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shittier: init at unstable-2023-12-22
Date: Mon, 19 Feb 2024 12:37:17 +0000
Message-ID: <289931.rc1494487848@nixpkgs.nixlore.dev>
In-Reply-To: <289931.patch.560f6dfb3e6e@nixpkgs.nixlore.dev>
References: <289931@nixpkgs.nixlore.dev> <289931.patch.560f6dfb3e6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289931#discussion_r1494487848
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shittier/package.nix b/pkgs/by-name/sh/shittier/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "c61b443c06dbaa8085a88b16360941cc4ba6baa2";
> +    hash = "sha256-qdG1PdIZGWoJI7KgJqM/fayubPbPk+od/SgKfZQADz8=";
> +  };
> +
> +  npmDepsHash = "sha256-oC9eOpoMZLZbyx9XnC4m5zzqORQWP62uRDNVZjyVnBs=";
> +
> +  meta = {
> +    description = "Shittier is an unconventional code formatting tool for JavaScript";

```suggestion
    description = "Unconventional code formatting tool for JavaScript";
```
