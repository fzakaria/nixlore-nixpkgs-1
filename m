From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby: init at 0.6.0
Date: Fri, 08 Dec 2023 21:38:59 +0000
Message-ID: <272948.rc1421046979@nixpkgs.nixlore.dev>
In-Reply-To: <272948.patch.ff4e032f0a80@nixpkgs.nixlore.dev>
References: <272948@nixpkgs.nixlore.dev> <272948.patch.ff4e032f0a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272948#discussion_r1421046979
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6472,6 +6472,8 @@ with pkgs;
>  
>    recyclarr = callPackage ../tools/video/recyclarr { };
>  
> +  tabby = callPackage ../development/tools/tabby { };

Use the new [`pkgs/by-name`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name) format to avoid editing this file
