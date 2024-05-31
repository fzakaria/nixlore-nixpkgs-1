From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add stdenv passthru chapter
Date: Fri, 31 May 2024 08:30:09 +0000
Message-ID: <315909.rc1621963550@nixpkgs.nixlore.dev>
In-Reply-To: <315909.patch.549a7c7535d4@nixpkgs.nixlore.dev>
References: <315909@nixpkgs.nixlore.dev> <315909.patch.549a7c7535d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315909#discussion_r1621963550
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/README.md b/pkgs/development/mobile/androidenv/README.md
> @@ -6,7 +6,7 @@
>  4. Update the relevant argument defaults in `compose-android-packages.nix`
>  
>  # How to run tests
> -You may need to make yourself familiar with [tests](https://nixos.org/manual/nixpkgs/stable/#var-meta-tests), and [Writing larger package tests](https://nixos.org/manual/nixpkgs/stable/#ssec-package-tests-writing) in the Manual, then run tests locally with:
> +You may need to make yourself familiar with [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests), and [Writing larger package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#writing-larger-package-tests), then run tests locally with:

Those kind of links are brittle. Because it doesn't link to a specific commit it can happen that somebody moves or renames the heading in that file and will break the link without anyone noticing.
