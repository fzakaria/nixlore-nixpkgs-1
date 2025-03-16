From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numbat: 1.15.0 -> 1.16.0
Date: Sun, 16 Mar 2025 19:26:19 +0000
Message-ID: <379172.rc1997689113@nixpkgs.nixlore.dev>
In-Reply-To: <379172.patch.00b4ff330fe1@nixpkgs.nixlore.dev>
References: <379172@nixpkgs.nixlore.dev> <379172.patch.00b4ff330fe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379172#discussion_r1997689113
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numbat/package.nix b/pkgs/by-name/nu/numbat/package.nix
> @@ -9,17 +9,17 @@
> [...]
>      tag = "v${version}";
> -    hash = "sha256-5XsrOAvBrmCG6k7YRwGZZtBP/o1jVVtBBTrwIT5CDX8=";
> +    hash = "sha256-1CAUl9NB1QjduXgwOIcMclXA6SpaTP+kd3j25BK5Q/8=";
>    };
>  
>    useFetchCargoVendor = true;
> -  cargoHash = "sha256-GYdg4LkGyKfu22C++ZkwkTGR11++hrX2Wnvb7Skn8NY=";
> +  cargoHash = "sha256-DUdJzpCzg6Z3i/COCllddOq7GMsHTHboWJxRx895gJo=";

specified: sha256-DUdJzpCzg6Z3i/COCllddOq7GMsHTHboWJxRx895gJo=
got:    sha256-EBfhi7puB2To/1GLbXW6Tz1zazDswvh+NqqBkeqRtAI=
            
When I build with nixpkgs-review this fails
