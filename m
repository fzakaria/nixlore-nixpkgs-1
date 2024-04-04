From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: add libs for audio and video support
Date: Thu, 04 Apr 2024 13:21:13 +0000
Message-ID: <300482.rc1551679151@nixpkgs.nixlore.dev>
In-Reply-To: <300482.patch.2d8675c56551@nixpkgs.nixlore.dev>
References: <300482@nixpkgs.nixlore.dev> <300482.patch.2d8675c56551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300482#discussion_r1551679151
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefoxpwa/package.nix b/pkgs/by-name/fi/firefoxpwa/package.nix
> @@ -1,22 +1,28 @@
> [...]
> -, libnotify
> -, xorg
> -, cups
> -, pciutils
> -, libcanberra-gtk3
> -, extraLibs ? [ ]
> -, nixosTests
> +{

Do not modify its order. This order is based on the order they are called below.
