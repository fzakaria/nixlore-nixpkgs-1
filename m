From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {audacious, audacious-plugins}: 4.3.1 -> 4.4, port to qt6
Date: Sat, 06 Jul 2024 09:50:54 +0000
Message-ID: <324857.rc1667340418@nixpkgs.nixlore.dev>
In-Reply-To: <324857.patch.fbc4ea0a51ef@nixpkgs.nixlore.dev>
References: <324857@nixpkgs.nixlore.dev> <324857.patch.fbc4ea0a51ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324857#discussion_r1667340418
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacious/default.nix b/pkgs/applications/audio/audacious/default.nix
> @@ -29,6 +30,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      qtbase
> +    qtsvg

qtwayland 🙃
