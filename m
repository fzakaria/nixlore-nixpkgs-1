From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/gnome: Document how python nautilus extensions work
Date: Thu, 05 Dec 2024 22:24:58 +0000
Message-ID: <352307.rc1872239380@nixpkgs.nixlore.dev>
In-Reply-To: <352307.patch.ba5c50be49fd@nixpkgs.nixlore.dev>
References: <352307@nixpkgs.nixlore.dev> <352307.patch.ba5c50be49fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352307#discussion_r1872239380
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.md b/nixos/modules/services/x11/desktop-managers/gnome.md
> @@ -132,6 +132,27 @@ Unfortunately, we lack a way for these to be managed in a completely declarative
> [...]
> +
> +```nix
> +environment.systemPackages = with pkgs; [
> +  gnome.nautilus-python
> +];
> +```
> +
> +In fact, any package that includes a python script at `/share/nautilus-python/extensions`, will provide a nautilus Python extension. Other examples include:

And this feels like a package specific docs which belong to project-specific docs: https://gitlab.gnome.org/GNOME/nautilus-python#running-extensions
