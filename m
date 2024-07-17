From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.4.1 -> 1.5.0
Date: Wed, 17 Jul 2024 18:35:28 +0000
Message-ID: <326187.rc1681559210@nixpkgs.nixlore.dev>
In-Reply-To: <326187.patch.cd8e02828ae3@nixpkgs.nixlore.dev>
References: <326187@nixpkgs.nixlore.dev> <326187.patch.cd8e02828ae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326187#discussion_r1681559210
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -21,13 +21,13 @@ let
> [...]
> -  version = "1.4.1";
> +  version = "1.5.0";
>  
>    src = fetchFromGitHub {
>      owner = "mesonbuild";
>      repo = "meson";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-RBE4AUF5fymUA87JEDWtpUFXmVPFzdhZgDI7/kscTx4=";

We are not using an SRI hash here?
