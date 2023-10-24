From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: 0.20.0 -> 0.21.0
Date: Tue, 24 Oct 2023 10:37:51 +0000
Message-ID: <262591.rc1369955791@nixpkgs.nixlore.dev>
In-Reply-To: <262591.rc1369782198@nixpkgs.nixlore.dev>
References: <262591@nixpkgs.nixlore.dev> <262591.rc1369782198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262591#discussion_r1369955791
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
> @@ -109,13 +102,25 @@ stdenv.mkDerivation rec {
> [...]
>      amf-headers
> +    intel-media-sdk
>      svt-av1
>      libappindicator
> +    libnotify
>    ] ++ lib.optionals cudaSupport [
>      cudaPackages.cudatoolkit
>    ];

Good catch -- I just figured upstream didn't care about aarch64 anymore 🙃
