From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] dart: Use Nix instead of Pub
Date: Tue, 31 Oct 2023 10:33:36 +0000
Message-ID: <263345.rc1377379836@nixpkgs.nixlore.dev>
In-Reply-To: <263345.patch.b0a2d432da49@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev> <263345.patch.b0a2d432da49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345#discussion_r1377379836
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-application/generators.nix b/pkgs/build-support/dart/build-dart-application/generators.nix
> @@ -0,0 +1,74 @@
> [...]
> +  # Passing these is recommended to ensure that the same steps are made to
> +  # prepare the sources in both this derivation and the one that builds the Dart
> +  # package.
> +  buildDrvArgs ? { }
> +, ...
> +}@args:
> +
> +# This is a fixed-output derivation and setup hook that can be used to fetch dependencies for Dart projects.

Not a fixed output derivation anymore

EDIT: fixed
