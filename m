From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Wed, 26 Mar 2025 00:09:16 +0000
Message-ID: <377785.rc2013094733@nixpkgs.nixlore.dev>
In-Reply-To: <377785.rc2013085325@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev> <377785.rc2013085325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#discussion_r2013094733
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
> @@ -47,20 +47,19 @@ buildPythonPackage {
> [...]
> +  # ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +  #   # This should match the SDK used by `torch` above
> +  #   apple-sdk_13
> +  #
> +  #   # error: unknown type name 'MPSGraphCompilationDescriptor'; did you mean 'MPSGraphExecutionDescriptor'?
> +  #   # https://developer.apple.com/documentation/metalperformanceshadersgraph/mpsgraphcompilationdescriptor/
> +  #   (darwinMinVersionHook "12.0")
> +  # ];

It was awaiting to be tested. I haven't done it yet.
