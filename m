From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package keymapp
Date: Wed, 20 Dec 2023 11:37:09 +0000
Message-ID: <268299.rc1432606383@nixpkgs.nixlore.dev>
In-Reply-To: <268299.rc1429172464@nixpkgs.nixlore.dev>
References: <268299@nixpkgs.nixlore.dev> <268299.rc1429172464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268299#discussion_r1432606383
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

> Hello,
>
>I'm going to add the icon to the tarball starting from next release expected end of this week. It will be called icon.png. Let me know if it works for you ?
>
>Best,
>Florian Didron,
>Lead Developer,
>ZSA Technology Labs Inc.

I think that this should be fine/good for our situation.
