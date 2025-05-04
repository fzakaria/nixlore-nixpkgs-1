From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sefenbu: init at unstable-2025-04-24
Date: Sun, 04 May 2025 19:20:03 +0000
Message-ID: <401568.rc2072691443@nixpkgs.nixlore.dev>
In-Reply-To: <401568.patch.d285eea4e0d8@nixpkgs.nixlore.dev>
References: <401568@nixpkgs.nixlore.dev> <401568.patch.d285eea4e0d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401568#discussion_r2072691443
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sefenbu/package.nix b/pkgs/by-name/se/sefenbu/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  wayland,
> +  alsa-lib,
> +  udev,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "sefenbu";
> +  version = "unstable-2025-04-24";

```suggestion
  version = "0.1.2-unstable-2025-04-24";
```
