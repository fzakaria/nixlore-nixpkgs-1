From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cromite: drop
Date: Mon, 09 Jun 2025 21:29:39 +0000
Message-ID: <413020.rc2136540553@nixpkgs.nixlore.dev>
In-Reply-To: <413020.rc2136512199@nixpkgs.nixlore.dev>
References: <413020@nixpkgs.nixlore.dev> <413020.rc2136512199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413020#discussion_r2136540553
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -454,6 +454,7 @@ mapAliases {
>    cosmic-tasks = tasks; # Added 2024-07-04
>    cpp-ipfs-api = cpp-ipfs-http-client; # Project has been renamed. Added 2022-05-15
>    crispyDoom = crispy-doom; # Added 2023-05-01
> +  cromite = throw "'cromite' has been removed from nixpkgs due to the absence of any committers among its maintainers"; # Added 2025-06-01

I thought that's way too specific of a reason for a user to see :P
