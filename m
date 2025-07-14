From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] agda: fixes for 2.8.0
Date: Mon, 14 Jul 2025 09:11:24 +0000
Message-ID: <424180.rc2204312883@nixpkgs.nixlore.dev>
In-Reply-To: <424180.patch.1288f57e5579@nixpkgs.nixlore.dev>
References: <424180@nixpkgs.nixlore.dev> <424180.patch.1288f57e5579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424180#discussion_r2204312883
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/standard-library/default.nix b/pkgs/development/libraries/agda/standard-library/default.nix
> @@ -8,23 +8,15 @@
> [...]
>      owner = "agda";
> -    rev = "v${version}";
> -    hash = "sha256-/Fy5EOSbVNXt6Jq0yKSnlNPW4SYfn+eCTAYFnMZrbR0=";
> +    rev = "6f8af9452e7fac27bc3b3ad068793b538f07668e";
> +    hash = "sha256-LD6KasmQ9ZHRNQJ0N4wjyc6JiSkZpmyqQq9B0Wta1n0=";
>    };
>  
> -  nativeBuildInputs = [ (ghcWithPackages (self: [ self.filemanip ])) ];

Same here, should be able to simplify the arguments above.
