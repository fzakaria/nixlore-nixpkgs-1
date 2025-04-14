From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-settings: add upstream patch looking up wallpaper in NixOS-specific path
Date: Mon, 14 Apr 2025 17:54:47 +0000
Message-ID: <398493.rc2042636928@nixpkgs.nixlore.dev>
In-Reply-To: <398493.rc2041460423@nixpkgs.nixlore.dev>
References: <398493@nixpkgs.nixlore.dev> <398493.rc2041460423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398493#discussion_r2042636928
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-settings/package.nix b/pkgs/by-name/co/cosmic-settings/package.nix
> @@ -36,6 +37,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-UKg3TIpyaqtynk6wLFFPpv69F74hmqfMVPra2+iFbvE=";
>    };
>  
> +  patches = [
> +    # TODO: This is merged and will be included in the 7th Alpha release, remove it then.
> +    (fetchpatch {
> +      url = "https://github.com/pop-os/cosmic-settings/commit/2e2898b31fabcb3f3b561e6c4cea2aca9de9b284.patch";

Opened https://github.com/pop-os/cosmic-settings/issues/1120
