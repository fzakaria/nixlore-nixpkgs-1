From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {gama-tui,gocovsh,golds,pkgsite,tcount}: init
Date: Fri, 06 Dec 2024 14:31:40 +0000
Message-ID: <358316.rc1873432401@nixpkgs.nixlore.dev>
In-Reply-To: <358316.patch.caa61788635a@nixpkgs.nixlore.dev>
References: <358316@nixpkgs.nixlore.dev> <358316.patch.caa61788635a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358316#discussion_r1873432401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gocovsh/package.nix b/pkgs/by-name/go/gocovsh/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-VZNu1uecFVVDgF4xDLTgkCahUWbM+1XASV02PEUfmr0=";
> +  };
> +
> +  vendorHash = "sha256-Fb7BIWojOSUIlBdjIt57CSvF1a+x33sB45Z0a86JMUg=";
> +
> +  # check pdfcpu drv if really need these
> +  # or write an update script

```suggestion
```
