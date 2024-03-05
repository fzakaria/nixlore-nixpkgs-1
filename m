From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] deepin desktop environment: Minor update
Date: Tue, 05 Mar 2024 20:11:49 +0000
Message-ID: <272406.rc1513429462@nixpkgs.nixlore.dev>
In-Reply-To: <272406.patch.7141db2ce4f0@nixpkgs.nixlore.dev>
References: <272406@nixpkgs.nixlore.dev> <272406.patch.7141db2ce4f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272406#discussion_r1513429462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/apps/deepin-compressor/default.nix b/pkgs/desktops/deepin/apps/deepin-compressor/default.nix
> @@ -20,20 +20,24 @@
> [...]
>      repo = pname;
>      rev = version;
> -    hash = "sha256-8qfpNM2rci4subdodxfJZLP3OvAxXl7QRl4MHGr15nA=";
> +    hash = "sha256-XNhG28VZifQrl3TZfx/OHnsAOo0eKrhGKDk+OjOYD8k=";
>    };
>  
> +  patches = [
> +     ./0001-fix-build-on-new-dtk.diff

```suggestion
    ./0001-fix-build-on-new-dtk.diff
```
