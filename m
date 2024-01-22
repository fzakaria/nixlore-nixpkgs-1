From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync: 3.8.6.50504 -> 3.8.7.50507
Date: Mon, 22 Jan 2024 11:58:39 +0000
Message-ID: <282870.rc1461758526@nixpkgs.nixlore.dev>
In-Reply-To: <282870.patch.a867b1df05fd@nixpkgs.nixlore.dev>
References: <282870@nixpkgs.nixlore.dev> <282870.patch.a867b1df05fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282870#discussion_r1461758526
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/insync/default.nix b/pkgs/applications/networking/insync/default.nix
> @@ -47,7 +47,8 @@ let
>      src = fetchurl {
>        # Find a binary from https://www.insynchq.com/downloads/linux#ubuntu.
>        url = "https://cdn.insynchq.com/builds/linux/insync_${version}-lunar_amd64.deb";
> -      sha256 = "sha256-BxTFtQ1rAsOuhKnH5vsl3zkM7WOd+vjA4LKZGxl4jk0=";
> +      sha256 = "sha256-Fu3tmnYhcm6xIEnkTtpmMJmEgIUnZdLsAtmIktWdrRs=";
> +      #sha256 = lib.fakeSha256;

this shouldn't be here.
