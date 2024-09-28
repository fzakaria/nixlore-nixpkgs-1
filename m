From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xen: init at 4.19.0
Date: Sat, 28 Sep 2024 20:47:22 +0000
Message-ID: <345171.rc1779753082@nixpkgs.nixlore.dev>
In-Reply-To: <345171.rc1779748317@nixpkgs.nixlore.dev>
References: <345171@nixpkgs.nixlore.dev> <345171.rc1779748317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345171#discussion_r1779753082
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -323,6 +323,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "doc" # The full Xen documentation in HTML format.
>      "dev" # Development headers.
>      "boot" # xen.gz kernel, policy file if Flask is enabled, xen.efi if EFI is enabled.
> +    # TODO: Python package to be in separate output/package.

I would prefer to resolve all of those TODOs after more progress on Qubes has made, and leave it TODO for now.
