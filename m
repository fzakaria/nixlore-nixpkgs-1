From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eyedropper: 1.0.0 -> 2.0.1
Date: Wed, 27 Nov 2024 14:50:30 +0000
Message-ID: <352751.rc1860802202@nixpkgs.nixlore.dev>
In-Reply-To: <352751.rc1853444498@nixpkgs.nixlore.dev>
References: <352751@nixpkgs.nixlore.dev> <352751.rc1853444498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352751#discussion_r1860802202
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ey/eyedropper/package.nix b/pkgs/by-name/ey/eyedropper/package.nix
> @@ -1,36 +1,37 @@
> [...]
> -, gtk4
> -, libadwaita
> -, rustc
> -, wrapGAppsHook4
> -, appstream-glib
> -, desktop-file-utils
> +{
> +  lib,

Ignored as the diff isn't too big
