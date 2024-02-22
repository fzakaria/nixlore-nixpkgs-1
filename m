From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logiops: 0.2.3 -> 0.3.3
Date: Thu, 22 Feb 2024 23:42:16 +0000
Message-ID: <289701.rc1500072379@nixpkgs.nixlore.dev>
In-Reply-To: <289701.rc1499872993@nixpkgs.nixlore.dev>
References: <289701@nixpkgs.nixlore.dev> <289701.rc1499872993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289701#discussion_r1500072379
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logiops/package.nix b/pkgs/by-name/lo/logiops/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    repo = "logiops";
> +    rev = "v${oldAttrs.version}";
> +    sha256 = "sha256-9nFTud5szQN8jpG0e/Bkp+I9ELldfo66SdfVCUTuekg=";
> +    # In v0.3.0, the `ipcgull` submodule was added as a dependency
> +    # https://github.com/PixlOne/logiops/releases/tag/v0.3.0
> +    fetchSubmodules = true;
> +  };
> +

I agree with right after `src`. But generally these formatting questions are not worth the time it takes to process them. Just commit it yourself if you'd like. Otherwise, it's okay if an attr is not in exactly the nicest order. It's a shared volunteer project.
