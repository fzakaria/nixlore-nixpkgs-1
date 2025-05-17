From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: remove `nix search` warning spam
Date: Sat, 17 May 2025 13:46:35 +0000
Message-ID: <407904.rc2094127108@nixpkgs.nixlore.dev>
In-Reply-To: <407904.rc2094114588@nixpkgs.nixlore.dev>
References: <407904@nixpkgs.nixlore.dev> <407904.rc2094114588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407904#discussion_r2094127108
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
> @@ -249,17 +249,24 @@ lib.genAttrs [
> [...]
> +      "llvmPackages_16"
> +      "rustPlatform"
> +      "xcodebuild"
> +    ]
> +    (
> +      name:
> +      lib.warn
> +        "apple_sdk_11_0.${name}: deprecated and will be removed in Nixpkgs 25.11; see <https://nixos.org/manual/nixpkgs/stable/#sec-darwin> for documentation and migration instructions"

Right, makes sense.
