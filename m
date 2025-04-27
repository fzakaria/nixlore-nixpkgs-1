From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zenmap: init at 7.95
Date: Sun, 27 Apr 2025 15:39:33 +0000
Message-ID: <393262.rc2062661767@nixpkgs.nixlore.dev>
In-Reply-To: <393262.patch.61cfe16f4fe4@nixpkgs.nixlore.dev>
References: <393262@nixpkgs.nixlore.dev> <393262.patch.61cfe16f4fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393262#discussion_r2062661767
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenmap/package.nix b/pkgs/by-name/ze/zenmap/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  fetchzip,
> +  nmap,
> +  python3Packages,
> +  wrapGAppsHook3,
> +  gobject-introspection,
> +}:
> +
> +python3Packages.buildPythonPackage rec {

```suggestion
python3Packages.buildPythonApplication rec {
```
Is recommended if you package an application
