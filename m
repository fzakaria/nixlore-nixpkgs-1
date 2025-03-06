From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ory-hydra: init at 2.3.0
Date: Thu, 06 Mar 2025 10:24:52 +0000
Message-ID: <387533.rc1983095396@nixpkgs.nixlore.dev>
In-Reply-To: <387533.patch.1230a3682e3c@nixpkgs.nixlore.dev>
References: <387533@nixpkgs.nixlore.dev> <387533.patch.1230a3682e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387533#discussion_r1983095396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ory-hydra/package.nix b/pkgs/by-name/or/ory-hydra/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-f/pBRrFMfpcYSfejIGpCD5Kywtg5oyovw5RemvRDPTs=";
> +  };
> +
> +  vendorHash = "sha256-g2NDPwLgM/LmndCgh5pXjc1DJ3pnGcHlWm+opPVK1bE=";
> +
> +  subPackages = [ "." ];
> +
> +  # Pass versioning information via ldflags

```suggestion
```
That is self explanatory
