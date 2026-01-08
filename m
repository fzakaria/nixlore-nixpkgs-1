From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-sn76489: init at 1.1.0
Date: Thu, 08 Jan 2026 20:38:47 +0000
Message-ID: <376530.rc2673822025@nixpkgs.nixlore.dev>
In-Reply-To: <376530.patch.2716d54694d4@nixpkgs.nixlore.dev>
References: <376530@nixpkgs.nixlore.dev> <376530.patch.2716d54694d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376530#discussion_r2673822025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-sn76489/package.nix b/pkgs/by-name/so/socalabs-sn76489/package.nix
> @@ -0,0 +1,154 @@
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
  # Disable VST building by default, since it has an unfree license
```
