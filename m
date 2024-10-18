From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.geoarrow-pandas: init at 0.1.2
Date: Fri, 18 Oct 2024 15:17:34 +0000
Message-ID: <349312.rc1806672093@nixpkgs.nixlore.dev>
In-Reply-To: <349312.patch.5f6dd3654ce8@nixpkgs.nixlore.dev>
References: <349312@nixpkgs.nixlore.dev> <349312.patch.5f6dd3654ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349312#discussion_r1806672093
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geoarrow-types/default.nix b/pkgs/development/python-modules/geoarrow-types/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    owner = "geoarrow";
> +    rev = "refs/tags/geoarrow-types-${version}";
> +    hash = "sha256-LySb4AsRuSirDJ73MAPpnMwPM2WFfG6X82areR4Y4lI=";
> +  };
> +
> +  sourceRoot = "${src.name}/geoarrow-types";
> +
> +  nativeBuildInputs = [ setuptools-scm ];

```suggestion
  build-system = [ setuptools-scm ];
```
