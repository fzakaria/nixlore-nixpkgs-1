From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_6.hiprand: init at 6.0.2
Date: Sun, 24 Mar 2024 21:59:38 +0000
Message-ID: <298451.rc1536920256@nixpkgs.nixlore.dev>
In-Reply-To: <298451.rc1536712985@nixpkgs.nixlore.dev>
References: <298451@nixpkgs.nixlore.dev> <298451.rc1536712985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298451#discussion_r1536920256
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/hiprand/default.nix b/pkgs/development/rocm-modules/6/hiprand/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  passthru.updateScript = rocmUpdateScript {
> +    name = finalAttrs.pname;
> +    owner = finalAttrs.src.owner;
> +    repo = finalAttrs.src.repo;
> +  };
> +
> +  meta = with lib; {
> +    description = "Generate pseudo-random and quasi-random numbers";

To be honest I'm not actually sure what they each actually do :laughing:  but noted, I'll read up and update it.
