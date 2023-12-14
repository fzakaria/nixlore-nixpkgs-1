From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-wide: cudaPackages attributes should not cause default eval to fail
Date: Thu, 14 Dec 2023 23:41:14 +0000
Message-ID: <274319.rc1427410435@nixpkgs.nixlore.dev>
In-Reply-To: <274319.patch.9bebd9e72d6b@nixpkgs.nixlore.dev>
References: <274319@nixpkgs.nixlore.dev> <274319.patch.9bebd9e72d6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274319#discussion_r1427410435
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/multiplex.nix b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
> @@ -20,7 +20,7 @@
>    # The featureRelease is used to populate meta.platforms (by way of looking at the attribute names)
>    # and to determine the outputs of the package.
>    # shimFn :: {package, redistArch} -> AttrSet

No longer true?
