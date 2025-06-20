From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kapitano: init at 1.1.2
Date: Fri, 20 Jun 2025 03:20:00 +0000
Message-ID: <417133.rc2157962396@nixpkgs.nixlore.dev>
In-Reply-To: <417133.patch.aa8481ac52cf@nixpkgs.nixlore.dev>
References: <417133@nixpkgs.nixlore.dev> <417133.patch.aa8481ac52cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417133#discussion_r2157962396
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kapitano/package.nix b/pkgs/by-name/ka/kapitano/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  libxml2,
> +  gobject-introspection,
> +  wrapGAppsHook4,
> +  librsvg,
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "kapitano";
> +  version = "1.1";

Could you update to 1.1.2?
