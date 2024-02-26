From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satellite: init at 0.4.2
Date: Mon, 26 Feb 2024 01:35:47 +0000
Message-ID: <289156.rc1501959281@nixpkgs.nixlore.dev>
In-Reply-To: <289156.patch.6b9d8372d96d@nixpkgs.nixlore.dev>
References: <289156@nixpkgs.nixlore.dev> <289156.patch.6b9d8372d96d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289156#discussion_r1501959281
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satellite/package.nix b/pkgs/by-name/sa/satellite/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +, gobject-introspection
> +, gtk3
> +, libhandy
> +, modemmanager
> +, wrapGAppsHook
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

```suggestion
python3Packages.buildPythonApplication rec {
```

every other usage should be changed to use this as well.
