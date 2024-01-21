From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ricochet-refresh: init at 3.0.18
Date: Sun, 21 Jan 2024 17:02:45 +0000
Message-ID: <281283.rc1460995135@nixpkgs.nixlore.dev>
In-Reply-To: <281283.patch.203e617d657a@nixpkgs.nixlore.dev>
References: <281283@nixpkgs.nixlore.dev> <281283.patch.203e617d657a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281283#discussion_r1460995135
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ricochet-refresh/package.nix b/pkgs/by-name/ri/ricochet-refresh/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    owner = "blueprint-freespeech";
> +    repo = pname;
> +    rev = "v${version}-release";
> +    sha256 = "sha256-QN2cxcYWGoszPdrWv+4FoTGNjQViK/OwxbBC6uoDhfA=";
> +    fetchSubmodules = true;
> +  };
> +
> +  sourceRoot = "source/src";

```suggestion
  sourceRoot = "${finalAttrs.src.name}/src";
```
