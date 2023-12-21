From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package keymapp
Date: Thu, 21 Dec 2023 12:27:32 +0000
Message-ID: <268299.rc1434010494@nixpkgs.nixlore.dev>
In-Reply-To: <268299.rc1429172464@nixpkgs.nixlore.dev>
References: <268299@nixpkgs.nixlore.dev> <268299.rc1429172464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268299#discussion_r1434010494
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keymapp/default.nix b/pkgs/applications/misc/keymapp/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -m755 -D keymapp "$out/bin/${pname}"
> +    install -Dm644 ${./keymapp.png} "$out/share/pixmaps/keymapp.png"

>Hi,
>
>I just released version 1.0.7 https://oryx.nyc3.cdn.digitaloceanspaces.com/keymapp/keymapp-1.0.7.tar.gz . The tarball includes the icon.png file.
>
>Best,
>Florian Didron,
>Lead Developer,
>ZSA Technology Labs Inc.

I already tried it out on my own package.
Icon is a bit different to what the Archlinux folks are using, but as its upstream i take it! :slightly_smiling_face: 
That is the patch I applied on my own package.

https://github.com/Shawn8901/nix-configuration/commit/f30d343f364028964c0c6c9270c30159f8beb30f
