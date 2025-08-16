From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roboenum: init at 0-unstable-2025-06-04
Date: Sat, 16 Aug 2025 00:40:34 +0000
Message-ID: <424051.rc2280070667@nixpkgs.nixlore.dev>
In-Reply-To: <424051.patch.3b68909ebc55@nixpkgs.nixlore.dev>
References: <424051@nixpkgs.nixlore.dev> <424051.patch.3b68909ebc55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424051#discussion_r2280070667
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roboenum/package.nix b/pkgs/by-name/ro/roboenum/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    owner = "QTShade";
> +    repo = "RoboEnum";
> +    # https://github.com/QTShade/RoboEnum/issues/2
> +    rev = "1401cfe41486c982cc38a2c2401689bd25963e1a";
> +    hash = "sha256-T4KVsMKxqrblznZhAeR+OV5xX5nCX/7Umf/xRK++Fqw=";
> +  };
> +
> +  sourceRoot = "${src.name}/${pname}";

```suggestion
  sourceRoot = "${src.name}/roboenum";
```
