From: "raylas" <raylas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direwolf: add portaudio dependency and buildInput
Date: Sat, 21 Oct 2023 22:51:46 +0000
Message-ID: <262606.rc1367808186@nixpkgs.nixlore.dev>
In-Reply-To: <262606.rc1367803562@nixpkgs.nixlore.dev>
References: <262606@nixpkgs.nixlore.dev> <262606.rc1367803562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262606#discussion_r1367808186
X-GitHub-Login: raylas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/direwolf/default.nix b/pkgs/applications/radio/direwolf/default.nix
> @@ -29,7 +30,8 @@ stdenv.mkDerivation rec {
>  
>    strictDeps = true;
>  
> -  buildInputs = lib.optionals stdenv.isLinux [ alsa-lib udev ]
> +  buildInputs = [ portaudio ]

Good catch by you as well! Present in latest commit.
