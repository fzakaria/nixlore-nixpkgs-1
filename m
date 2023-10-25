From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Wed, 25 Oct 2023 00:06:03 +0000
Message-ID: <263242.rc1370959989@nixpkgs.nixlore.dev>
In-Reply-To: <263242.rc1370934663@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.rc1370934663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1370959989
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1082,6 +1082,8 @@ with pkgs;
>  
>    mongosh = callPackage ../development/tools/mongosh { };
>  
> +  monophony = callPackage ../applications/audio/monophony { };

yes, it'd also be `package.nix` instead of `default.nix`
