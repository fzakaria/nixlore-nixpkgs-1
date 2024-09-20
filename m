From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] way-shell: init package and module
Date: Fri, 20 Sep 2024 10:47:55 +0000
Message-ID: <343051.rc1768394980@nixpkgs.nixlore.dev>
In-Reply-To: <343051.patch.0959e3a970ea@nixpkgs.nixlore.dev>
References: <343051@nixpkgs.nixlore.dev> <343051.patch.0959e3a970ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343051#discussion_r1768394980
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/way-shell/package.nix b/pkgs/by-name/wa/way-shell/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  wayland-protocols,
> +  wireplumber,
> +  nix-update-script,
> +}:
> +let
> +  pname = "way-shell";
> +  version = "0.0.7";
> +

```suggestion
```
