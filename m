From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Seadrive
Date: Wed, 17 Apr 2024 12:33:21 +0000
Message-ID: <303872.rc1568768667@nixpkgs.nixlore.dev>
In-Reply-To: <303872.patch.8e7e18e16105@nixpkgs.nixlore.dev>
References: <303872@nixpkgs.nixlore.dev> <303872.patch.8e7e18e16105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303872#discussion_r1568768667
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seadrive-fuse/package.nix b/pkgs/by-name/se/seadrive-fuse/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    owner = "haiwen";
> +    repo = "seadrive-fuse";
> +    rev = "v${version}";
> +    sha256 = "072sx4wvj3gbslv3hn4sifr28fy812b8aja9d7phl1w4yix9l55z";
> +  };
> +
> +  patches = [];
> +

Is there a reason this is included if it's empty?
