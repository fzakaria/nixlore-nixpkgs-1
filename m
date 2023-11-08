From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tplay: init at 0.45
Date: Wed, 08 Nov 2023 00:45:33 +0000
Message-ID: <266041.rc1385805224@nixpkgs.nixlore.dev>
In-Reply-To: <266041.r1719100783@nixpkgs.nixlore.dev>
References: <266041@nixpkgs.nixlore.dev> <266041.r1719100783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266041#discussion_r1385805224
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tplay/package.nix b/pkgs/by-name/tp/tplay/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ffmpeg,
> +  alsa-lib,
> +  fetchFromGitHub,
> +  rustPlatform
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "tplay";
> +  version = "0.45";

```suggestion
  version = "0.4.5";
```
