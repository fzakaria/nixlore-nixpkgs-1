From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gpac: add ffmpeg support & refactor
Date: Sun, 02 Nov 2025 23:39:25 +0000
Message-ID: <424904.rc2485089469@nixpkgs.nixlore.dev>
In-Reply-To: <424904.patch.62d9589af359@nixpkgs.nixlore.dev>
References: <424904@nixpkgs.nixlore.dev> <424904.patch.62d9589af359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424904#discussion_r2485089469
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14675,4 +14675,17 @@ with pkgs;
> [...]
> +
> +  gpac = callPackage ../by-name/gp/gpac/package.nix {
> +    ffmpeg = ffmpeg.override {
> +      version = "7.0.2";
> +      hash = "sha256-6bcTxMt0rH/Nso3X7zhrFNkkmWYtxsbUqVQKh25R1Fs=";
> +      ffmpegVariant = "headless";
> +    };
> +  };

Unfortunately this will soon not be supported (#454525). We can override ffmpeg in gpac instead. 


```suggestion
```
