From: "luigifab" <luigifab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] awf: 1.4.0 -> 3.0.0
Date: Thu, 19 Jun 2025 07:41:31 +0000
Message-ID: <417475.rc2156359424@nixpkgs.nixlore.dev>
In-Reply-To: <417475.rc2155414967@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev> <417475.rc2155414967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475#discussion_r2156359424
X-GitHub-Login: luigifab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awf/package.nix b/pkgs/by-name/aw/awf/package.nix
> @@ -29,23 +32,54 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      gtk2
>      gtk3
> +    gtk4
>    ];

Yes I know, but the idea of ​​awf (original or fork) is to allow updating themes from gtk2 to gtk3.
With both gtk2 and gtk3 builds, you can easily compare the two themes, because windows layout are identical.

Without the gtk2 build, as I said to Debian Reviewers, awf is.... almost useless, mainly because gtk3 provide *gtk3-widget-factory* (and gtk4 provide *gtk4-widget-factory*).
