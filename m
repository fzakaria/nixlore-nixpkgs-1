From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] toml11: 3.7.1 -> 4.2.0
Date: Thu, 15 Aug 2024 21:13:25 +0000
Message-ID: <331649.rc1719003218@nixpkgs.nixlore.dev>
In-Reply-To: <331649.patch.9ef696dc5327@nixpkgs.nixlore.dev>
References: <331649@nixpkgs.nixlore.dev> <331649.patch.9ef696dc5327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331649#discussion_r1719003218
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toml11/package.nix b/pkgs/by-name/to/toml11/package.nix
> @@ -1,25 +1,37 @@
> [...]
> +  ninja,
> +  stdenv,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "toml11";
> -  version = "3.7.1";
> +  version = "4.1.0";

```suggestion
  version = "4.2.0";
```

Please add this link to the body of commit message:

> https://github.com/ToruNiina/toml11/releases/tag/v4.2.0
