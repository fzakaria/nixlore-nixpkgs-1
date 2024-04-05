From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parlatype: 4.0 -> 4.1
Date: Fri, 05 Apr 2024 18:37:04 +0000
Message-ID: <301848.rc1554125981@nixpkgs.nixlore.dev>
In-Reply-To: <301848.rc1554112036@nixpkgs.nixlore.dev>
References: <301848@nixpkgs.nixlore.dev> <301848.rc1554112036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301848#discussion_r1554125981
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/parlatype/default.nix b/pkgs/applications/audio/parlatype/default.nix
> @@ -53,6 +54,7 @@ stdenv.mkDerivation rec {
>      gtk4
>      hicolor-icon-theme
>      isocodes
> +    libadwaita

Oh, sorry, I didn’t see that the diff was folded in the middle.
