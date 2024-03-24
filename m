From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: 1.2.3 -> 1.2.5
Date: Sun, 24 Mar 2024 10:36:26 +0000
Message-ID: <298591.rc1536785968@nixpkgs.nixlore.dev>
In-Reply-To: <298591.patch.fa64184bafd6@nixpkgs.nixlore.dev>
References: <298591@nixpkgs.nixlore.dev> <298591.patch.fa64184bafd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298591#discussion_r1536785968
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
> @@ -71,12 +71,6 @@ stdenv.mkDerivation rec {
> [...]
>        sha256 = "0hfadrycb60sm6hb6by4ycgaqc9sgrhh42k39v8xpmcvdzxrsq2n";
>      })
> -
> -    # fix parsing lines with optional fields in fstab etc. NOTE: Remove for the next release since it has been merged upstream
> -    (fetchurl {
> -      url = "https://git.musl-libc.org/cgit/musl/patch/?id=751bee0ee727e8d8b003c87cff77ac76f1dbecd6";
> -      sha256 = "sha256-qCw132TCSaZrkISmtDb8Q8ufyt8sAJdwACkvfwuoi/0=";
> -    })

^ patch included in release 1.2.4
