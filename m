From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Fri, 24 Nov 2023 14:20:45 +0000
Message-ID: <268378.rc1404403169@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1401289369@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1401289369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1404403169
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6955,6 +6955,8 @@ with pkgs;
>  
>    colormake = callPackage ../development/tools/build-managers/colormake { };
>  
> +  comfyui-custom-nodes = recurseIntoAttrs (callPackage ../by-name/co/comfyui/custom-nodes.nix { });

Or alternatively, making it easy to override what `torch` is with an overlay. (it's not easy, right now).
