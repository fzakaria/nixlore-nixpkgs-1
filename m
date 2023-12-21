From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-pip-generator: init at unstable-2023-11-27
Date: Thu, 21 Dec 2023 18:42:31 +0000
Message-ID: <274751.rc1434395617@nixpkgs.nixlore.dev>
In-Reply-To: <274751.rc1429315579@nixpkgs.nixlore.dev>
References: <274751@nixpkgs.nixlore.dev> <274751.rc1429315579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274751#discussion_r1434395617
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

`pkgs/by-name` will be required in the near future. See https://github.com/NixOS/nixpkgs/pull/275539
