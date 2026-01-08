From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-voc: init at 1.1.0
Date: Thu, 08 Jan 2026 20:41:26 +0000
Message-ID: <376541.rc2673829769@nixpkgs.nixlore.dev>
In-Reply-To: <376541.patch.fb6965872648@nixpkgs.nixlore.dev>
References: <376541@nixpkgs.nixlore.dev> <376541.patch.fb6965872648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376541#discussion_r2673829769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-voc/package.nix b/pkgs/by-name/so/socalabs-voc/package.nix
> @@ -0,0 +1,160 @@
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
  # Disable VST building by default, since it is unfree
```
