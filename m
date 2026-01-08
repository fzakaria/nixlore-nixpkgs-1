From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-rp2a03: init at 1.1.0
Date: Thu, 08 Jan 2026 20:35:33 +0000
Message-ID: <376535.rc2673810693@nixpkgs.nixlore.dev>
In-Reply-To: <376535.patch.717b6f327ae5@nixpkgs.nixlore.dev>
References: <376535@nixpkgs.nixlore.dev> <376535.patch.717b6f327ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376535#discussion_r2673810693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-rp2a03/package.nix b/pkgs/by-name/so/socalabs-rp2a03/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +  expat,
> +  libGL,
> +  libjack2,
> +  curl,
> +  ninja,
> +  writableTmpDirAsHomeHook,
> +  nix-update-script,
> +  # Disable VST building by default, since NixOS doesn't have a VST license

```suggestion
  # Disable VST building by default, since its license is unfree
```
