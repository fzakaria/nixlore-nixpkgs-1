From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lrcget: init at 0.4.0
Date: Sat, 15 Jun 2024 21:24:14 +0000
Message-ID: <318068.rc1641529486@nixpkgs.nixlore.dev>
In-Reply-To: <318068.rc1639509145@nixpkgs.nixlore.dev>
References: <318068@nixpkgs.nixlore.dev> <318068.rc1639509145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318068#discussion_r1641529486
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +    npmDepsHash = "sha256-qQ5UMO3UuD6IvUveTRF35qTlGq5PMbxp1Q4UroDqVtk=";
> +
> +    # packageJSON = ./package.json;
> +    postBuild = ''
> +      cp -r dist/ $out
> +    '';
> +  };

thx for the suggestion, updated

>  The main reason for doing this would be to allow overriding this in case someone needs to for whatever reason, as well as allowing users to build the frontend (and test the package more easily)

if you have time, i would love to see an example for this, ama new in nix
