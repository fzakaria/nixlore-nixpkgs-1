From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Tue, 24 Oct 2023 23:27:00 +0000
Message-ID: <263242.rc1370936061@nixpkgs.nixlore.dev>
In-Reply-To: <263242.rc1370934663@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.rc1370934663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1370936061
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1082,6 +1082,8 @@ with pkgs;
>  
>    mongosh = callPackage ../development/tools/mongosh { };
>  
> +  monophony = callPackage ../applications/audio/monophony { };

Oh, okay, thanks! Is this documented anywhere, i havent heard of by-name, so i don't know how to do it.
