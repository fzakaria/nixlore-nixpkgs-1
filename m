From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] menulibre: init at 2.2.3
Date: Tue, 13 Feb 2024 03:29:07 +0000
Message-ID: <264513.rc1487115546@nixpkgs.nixlore.dev>
In-Reply-To: <264513.patch.0fb4434d0e90@nixpkgs.nixlore.dev>
References: <264513@nixpkgs.nixlore.dev> <264513.patch.0fb4434d0e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264513#discussion_r1487115546
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/menulibre/package.nix b/pkgs/by-name/me/menulibre/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +, intltool
> +, gobject-introspection
> +, wrapGAppsHook
> +, testers
> +, menulibre
> +}:
> +
> +python3Packages.buildPythonPackage rec {

```suggestion
python3Packages.buildPythonApplication rec {
```

sorry, hopefully this is last change
