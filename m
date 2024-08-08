From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add ypbind-mt package
Date: Thu, 08 Aug 2024 01:01:37 +0000
Message-ID: <333099.rc1708283020@nixpkgs.nixlore.dev>
In-Reply-To: <333099.patch.a62ec9ed4870@nixpkgs.nixlore.dev>
References: <333099@nixpkgs.nixlore.dev> <333099.patch.a62ec9ed4870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333099#discussion_r1708283020
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yp/ypbind-mt/package.nix b/pkgs/by-name/yp/ypbind-mt/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "thkukuk";
> +    repo = "ypbind-mt";
> +    rev = "v${version}";
> +    hash = "sha256-P8LH1vBTrNdgUQhzeixxBZR4atXyRVF+DuUbR6UeBJY=";
> +  };
> +
> +  outputs = [ "out" ];

```suggestion
```
