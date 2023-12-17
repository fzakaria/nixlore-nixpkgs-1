From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-pip-generator: init at unstable-2023-11-27
Date: Sun, 17 Dec 2023 23:54:06 +0000
Message-ID: <274751.rc1429315579@nixpkgs.nixlore.dev>
In-Reply-To: <274751@nixpkgs.nixlore.dev>
References: <274751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274751#discussion_r1429315579
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8187,6 +8187,8 @@ with pkgs;
>      binutils = binutils-unwrapped;
>    };
>  
> +  flatpak-pip-generator = callPackage ../development/tools/flatpak-pip-generator { };

Use [`pkgs/by-name`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name) so you don't have to edit this file
