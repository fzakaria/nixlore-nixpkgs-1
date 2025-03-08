From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: add IME support
Date: Sat, 08 Mar 2025 09:56:44 +0000
Message-ID: <387135.rc1986043330@nixpkgs.nixlore.dev>
In-Reply-To: <387135.rc1982172271@nixpkgs.nixlore.dev>
References: <387135@nixpkgs.nixlore.dev> <387135.rc1982172271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387135#discussion_r1986043330
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
> @@ -23,6 +23,9 @@
>    check,
>    glib,
>    buildPackages,
> +
> +  imeSupport ? false,

Thanks for the review, yeah I wondered about having it by default, I pushed a new version without the `imeSupport` flag
