From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery: 2.53.3 -> 3.4.0
Date: Fri, 04 Jul 2025 07:16:53 +0000
Message-ID: <417877.rc2184600033@nixpkgs.nixlore.dev>
In-Reply-To: <417877.rc2177506382@nixpkgs.nixlore.dev>
References: <417877@nixpkgs.nixlore.dev> <417877.rc2177506382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417877#discussion_r2184600033
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -855,6 +855,7 @@ mapAliases {
>    godot-export-templates = lib.warnOnInstantiate "godot-export-templates has been renamed to godot-export-templates-bin" godot-export-templates-bin;
>  
>    go-thumbnailer = thud; # Added 2023-09-21
> +  go-mockery_3 = go-mockery; # Added 2025-06-18

Can you drop this and fix the merge conflicts?
