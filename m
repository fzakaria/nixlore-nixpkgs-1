From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chntpw: patch to build with gcc14
Date: Thu, 02 Jan 2025 21:18:04 +0000
Message-ID: <370154.rc1901267175@nixpkgs.nixlore.dev>
In-Reply-To: <370154.patch.4daba66b8502@nixpkgs.nixlore.dev>
References: <370154@nixpkgs.nixlore.dev> <370154.patch.4daba66b8502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370154#discussion_r1901267175
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chntpw/package.nix b/pkgs/by-name/ch/chntpw/package.nix
> @@ -58,6 +58,10 @@ stdenv.mkDerivation rec {
>        url = "https://sources.debian.org/data/main/c/chntpw/140201-1/debian/patches/14_improve_description";
>        sha256 = "11y5kc4dh4zv24nkb0jw2zwlifx6nzsd4jbizn63l6dbpqgb25rs";
>      })
> +    (fetchpatch {
> +      url = "https://git.launchpad.net/ubuntu/+source/chntpw/plain/debian/patches/17_hexdump-pointer-type.patch";
> +      sha256 = "1jss370f1anhzfvq9753j1h38qvxvp13ds0q379f78ijh8sr6xj0";

nixpkgs-review complained about this hash
