From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.5.0
Date: Fri, 18 Jul 2025 05:13:57 +0000
Message-ID: <417613.rc2214918049@nixpkgs.nixlore.dev>
In-Reply-To: <417613.patch.1b069079496c@nixpkgs.nixlore.dev>
References: <417613@nixpkgs.nixlore.dev> <417613.patch.1b069079496c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417613#discussion_r2214918049
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -658,6 +658,7 @@ mapAliases {
>  
>    ### F ###
>  
> +  f3d_egl = throw "'f3d_egl' has been removed, consider using 'f3d' instead"; # added 2025-06-18

Should this just be an alias for `f3d` instead? Maybe with a `lib.warn`.
