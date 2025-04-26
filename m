From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootspec: generalize the bootspec tooling packaging
Date: Sat, 26 Apr 2025 21:42:31 +0000
Message-ID: <401484.rc2061627839@nixpkgs.nixlore.dev>
In-Reply-To: <401484.rc2061625906@nixpkgs.nixlore.dev>
References: <401484@nixpkgs.nixlore.dev> <401484.rc2061625906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401484#discussion_r2061627839
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bootspec-lix/package.nix b/pkgs/by-name/bo/bootspec-lix/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  patches = [
> +    # https://github.com/DeterminateSystems/bootspec/pull/127
> +    # Fixes the synthesize tool for aarch64-linux
> +    (fetchpatch {
> +      name = "aarch64-support.patch";
> +      url = "https://github.com/DeterminateSystems/bootspec/commit/1d0e925f360f0199f13422fb7541225fd162fd4f.patch";

Immutable, but the patch will be (finally) merged.
