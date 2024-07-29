From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/interoperability: new chapter and section on CycloneDX
Date: Mon, 29 Jul 2024 10:57:02 +0000
Message-ID: <316626.rc1695015545@nixpkgs.nixlore.dev>
In-Reply-To: <316626.patch.0a99286c205c@nixpkgs.nixlore.dev>
References: <316626@nixpkgs.nixlore.dev> <316626.patch.0a99286c205c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316626#discussion_r1695015545
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/interoperability/cyclonedx.md b/doc/interoperability/cyclonedx.md
> @@ -0,0 +1,80 @@
> [...]
> +      { name, url, sha256, ... }:
> +      pkgs.fetchzip {
> +        inherit name url sha256;
> +      };
> +  };
> +
> +in methods.${fodProps.method} fodProps
> +

```suggestion
```
