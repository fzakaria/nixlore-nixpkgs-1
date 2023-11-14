From: "brokenpip3" <brokenpip3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] feat(bats): bats-libs add pre/postinstall hook and use finalAttrs, update bats-file to 0.4.0 and add bats-detik
Date: Tue, 14 Nov 2023 22:09:55 +0000
Message-ID: <265652.rc1393367300@nixpkgs.nixlore.dev>
In-Reply-To: <265652.rc1382604310@nixpkgs.nixlore.dev>
References: <265652@nixpkgs.nixlore.dev> <265652.rc1382604310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265652#discussion_r1393367300
X-GitHub-Login: brokenpip3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bats/libraries.nix b/pkgs/development/interpreters/bats/libraries.nix
> @@ -47,6 +47,29 @@
> [...]
> +    };
> +    dontBuild = true;
> +    installPhase = ''
> +      mkdir -p "$out/share/bats/bats-detik"
> +      cp -r lib/* "$out/share/bats/bats-detik"
> +    '';
> +    meta = {
> +      description = "A library to ease e2e tests of applications in K8s environments";

:heavy_check_mark: ty
