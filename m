From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edid-generator: 2018-03-15 -> 2023-11-15
Date: Wed, 15 Nov 2023 12:48:25 +0000
Message-ID: <267652.rc1394154246@nixpkgs.nixlore.dev>
In-Reply-To: <267652.patch.7333ef5b8f73@nixpkgs.nixlore.dev>
References: <267652@nixpkgs.nixlore.dev> <267652.patch.7333ef5b8f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267652#discussion_r1394154246
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/edid-generator/default.nix b/pkgs/tools/misc/edid-generator/default.nix
> @@ -5,43 +5,65 @@
> [...]
> +  version = "master-2023-11-15";
> +
> +  # so `hardware.firmware` doesn't compress it
> +  compressFirmware = false;
>  
>    src = fetchFromGitHub {
> -    owner = "akatrevorjay";
> +    # switch back after https://github.com/akatrevorjay/edid-generator/pull/29 is merged

Please do a fetchpatch with the GitHub patch URL, and add a comment linking to your PR I'm the line before the patch.
