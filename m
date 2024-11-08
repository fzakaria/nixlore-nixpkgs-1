From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ts_query_ls: init at 1.0.1
Date: Fri, 08 Nov 2024 08:14:35 +0000
Message-ID: <350834.rc1833903573@nixpkgs.nixlore.dev>
In-Reply-To: <350834.patch.c9a3c08a8a51@nixpkgs.nixlore.dev>
References: <350834@nixpkgs.nixlore.dev> <350834.patch.c9a3c08a8a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350834#discussion_r1833903573
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/ts_query_ls/package.nix b/pkgs/by-name/ts/ts_query_ls/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "ribru17";
> +    repo = "ts_query_ls";
> +    rev = "v${version}";
> +    hash = "sha256-jhlFFNzGP9SNw4G2arGPQzQ7KQ4duCse/CQoK9lWaPk=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +

```suggestion
  doCheck = false; # no tests
```
