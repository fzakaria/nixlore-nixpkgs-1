From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove some gnome2 dependents
Date: Fri, 28 Jun 2024 01:01:57 +0000
Message-ID: <322986.rc1657975070@nixpkgs.nixlore.dev>
In-Reply-To: <322986.patch.3c24501e7e9b@nixpkgs.nixlore.dev>
References: <322986@nixpkgs.nixlore.dev> <322986.patch.3c24501e7e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322986#discussion_r1657975070
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -202,6 +202,7 @@ mapAliases ({
>    collada-dom = opencollada; # added 2024-02-21
>    composable_kernel = throw "'composable_kernel' has been replaced with 'rocmPackages.composable_kernel'"; # Added 2023-10-08
>    cope = throw "'cope' has been removed, as it is broken in nixpkgs since it was added, and fixing it is not trivial"; # Added 2024-04-12
> +  coriander = throw "'coriander' has been removed"; # Added 2024-06-27

Explain why in the throw string.
