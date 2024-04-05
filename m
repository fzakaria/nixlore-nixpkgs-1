From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace wrapGAppsHook with wrapGAppsHook4 for gtk4 apps
Date: Fri, 05 Apr 2024 16:18:09 +0000
Message-ID: <301865.rc1553962685@nixpkgs.nixlore.dev>
In-Reply-To: <301865.patch.9dddc116d515@nixpkgs.nixlore.dev>
References: <301865@nixpkgs.nixlore.dev> <301865.patch.9dddc116d515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301865#discussion_r1553962685
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audio-sharing/package.nix b/pkgs/by-name/au/audio-sharing/package.nix
> @@ -59,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
>      gst_all_1.gstreamer
>      gtk4
>      libadwaita
> +    dbus

Why dbus?
