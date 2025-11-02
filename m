From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gpac: add ffmpeg support & refactor
Date: Sun, 02 Nov 2025 23:45:07 +0000
Message-ID: <424904.rc2485091864@nixpkgs.nixlore.dev>
In-Reply-To: <424904.patch.62d9589af359@nixpkgs.nixlore.dev>
References: <424904@nixpkgs.nixlore.dev> <424904.patch.62d9589af359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424904#discussion_r2485091864
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14675,4 +14675,17 @@ with pkgs;
> [...]
> +    ffmpeg = ffmpeg.override {
> +      version = "7.0.2";
> +      hash = "sha256-6bcTxMt0rH/Nso3X7zhrFNkkmWYtxsbUqVQKh25R1Fs=";
> +      ffmpegVariant = "headless";
> +    };
> +  };
> +
> +  gpac_nightly = callPackage ../by-name/gp/gpac/package.nix {

(no action needed) In contrast, this definition can be here, because this attribute is not also defined in by-name.
