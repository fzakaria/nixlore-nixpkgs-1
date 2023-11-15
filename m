From: "brokenpip3" <brokenpip3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] feat(bats): bats-libs add pre/postinstall hook and use finalAttrs, update bats-file to 0.4.0 and add bats-detik
Date: Wed, 15 Nov 2023 21:55:47 +0000
Message-ID: <265652.rc1394869486@nixpkgs.nixlore.dev>
In-Reply-To: <265652.rc1382641047@nixpkgs.nixlore.dev>
References: <265652@nixpkgs.nixlore.dev> <265652.rc1382641047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265652#discussion_r1394869486
X-GitHub-Login: brokenpip3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bats/libraries.nix b/pkgs/development/interpreters/bats/libraries.nix
> @@ -47,6 +47,29 @@
> [...]
> +      cp -r lib/* "$out/share/bats/bats-detik"
> +    '';
> +    meta = {
> +      description = "A library to ease e2e tests of applications in K8s environments";
> +      platforms = lib.platforms.all;
> +      homepage = "https://github.com/bats-core/bats-detik";
> +      license = lib.licenses.cc0;
> +      maintainers = with lib.maintainers; [ brokenpip3 ];

done https://github.com/NixOS/nixpkgs/pull/265652/commits/227e6cdb9dd6214c88c15b68d33dfe71a6209b02, thanks!
