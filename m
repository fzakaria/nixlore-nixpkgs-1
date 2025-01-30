From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pflotran: init at 6.0.1
Date: Thu, 30 Jan 2025 16:26:46 +0000
Message-ID: <377999.rc1935909497@nixpkgs.nixlore.dev>
In-Reply-To: <377999.rc1935823092@nixpkgs.nixlore.dev>
References: <377999@nixpkgs.nixlore.dev> <377999.rc1935823092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377999#discussion_r1935909497
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17068,6 +17068,22 @@ with pkgs;
> [...]
>  
> +  ### SCIENCE/GEOLOGY
> +  pflotran = 
> +    let customHdf5 = hdf5.override {
> +      mpiSupport = true;
> +      fortranSupport = true;
> +      cppSupport = false;
> +    };

Yup, done.
