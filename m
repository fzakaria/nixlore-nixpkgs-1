From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firedragon: init at 11.20.0-1
Date: Mon, 02 Dec 2024 02:15:29 +0000
Message-ID: <332242.rc1865127733@nixpkgs.nixlore.dev>
In-Reply-To: <332242.rc1829284254@nixpkgs.nixlore.dev>
References: <332242@nixpkgs.nixlore.dev> <332242.rc1829284254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332242#discussion_r1865127733
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29218,6 +29218,13 @@ with pkgs;
>      libName = "librewolf";
>    };
>  
> +  firedragon-unwrapped = callPackage ../applications/networking/browsers/firedragon {};

> Well I was able to read that message 😋 but as stated in the PR I got an error doing it that way (`wasm-ld: error: unknown argument: --undefined-version`)

I'm pretty sure this is not related. Unless you have made your own (you must know) tricky patterns such as relative paths outside the import path.
