From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_20: init at 2.20.5; nixVersions.unstable: 2.19 -> 2.20
Date: Thu, 22 Feb 2024 19:20:28 +0000
Message-ID: <285264.rc1499795748@nixpkgs.nixlore.dev>
In-Reply-To: <285264.rc1499191814@nixpkgs.nixlore.dev>
References: <285264@nixpkgs.nixlore.dev> <285264.rc1499191814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285264#discussion_r1499795748
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -242,6 +253,19 @@ in lib.makeExtensible (self: ({
> [...]
> +    version = "2.20.2";
> +    hash = "sha256-avydDtF3k+FfBMh60TIVqoqPy0mjqwjZnw1gFba+7T0=";
> +    patches = [
> +      # Handle empty Git repositories / workdirs
> +      # required for /lib/tests/release.nix
> +      (fetchpatch {
> +        url = "https://github.com/NixOS/nix/pull/10044.patch";
> +        hash = "sha256-82msSjZs53eJ8XHPKViv7NagXjOQr7C2GzXdg/B4C50=";

same here
