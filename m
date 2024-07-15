From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird-128: init at 128.0esr (+refactor)
Date: Mon, 15 Jul 2024 06:40:07 +0000
Message-ID: <326873.rc1677368043@nixpkgs.nixlore.dev>
In-Reply-To: <326873.rc1677018274@nixpkgs.nixlore.dev>
References: <326873@nixpkgs.nixlore.dev> <326873.rc1677018274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326873#discussion_r1677368043
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
> @@ -1,17 +1,15 @@
> [...]
>      binaryName = pname;
>      src = fetchurl {
>        url = "mirror://mozilla/thunderbird/releases/${version}/source/thunderbird-${version}.source.tar.xz";
> -      sha512 = "182f35e8e5ece98d18dfefe106c73bc97fbc619f59772d9b3455b7c8af412021ecc5eae97a12515224e91deb814abb7a6ef7f538c450e9e77fdfd84078678038";
> +      inherit sha512;
>      };
>      extraPatches = [
>        # The file to be patched is different from firefox's `no-buildconfig-ffx90.patch`.

It's rust, gcc, two clangs and more ... insane bloat.
