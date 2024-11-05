From: "dr460nf1r3" <dr460nf1r3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firedragon: init at 11.20.0-1
Date: Tue, 05 Nov 2024 14:25:48 +0000
Message-ID: <332242.rc1829448213@nixpkgs.nixlore.dev>
In-Reply-To: <332242.rc1829284254@nixpkgs.nixlore.dev>
References: <332242@nixpkgs.nixlore.dev> <332242.rc1829284254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332242#discussion_r1829448213
X-GitHub-Login: dr460nf1r3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29218,6 +29218,13 @@ with pkgs;
>      libName = "librewolf";
>    };
>  
> +  firedragon-unwrapped = callPackage ../applications/networking/browsers/firedragon {};

Well I was able to read that message 😋 but as stated in the PR I got an error doing it that way (`wasm-ld: error: unknown argument: --undefined-version`)
