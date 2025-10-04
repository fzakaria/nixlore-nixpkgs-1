From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Sat, 04 Oct 2025 13:37:49 +0000
Message-ID: <369574.rc2403978845@nixpkgs.nixlore.dev>
In-Reply-To: <369574.rc2403887371@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.rc2403887371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r2403978845
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gpu-screen-recorder-notification";
> +  version = "1.0.8";
> +
> +  src = fetchgit {
> +    url = "https://repo.dec05eba.com/${pname}";

The idea was keeping the `gpu-screen-recorder-*` packages as similar as possible for easier syncing, but I also hit the exact same annoyance, so I might go back on it.
