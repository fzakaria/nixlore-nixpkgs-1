From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cromite: drop
Date: Thu, 12 Jun 2025 20:57:28 +0000
Message-ID: <413020.rc2143643878@nixpkgs.nixlore.dev>
In-Reply-To: <413020.rc2143627707@nixpkgs.nixlore.dev>
References: <413020@nixpkgs.nixlore.dev> <413020.rc2143627707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413020#discussion_r2143643878
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -460,6 +460,7 @@ mapAliases {
>    cosmic-tasks = tasks; # Added 2024-07-04
>    cpp-ipfs-api = cpp-ipfs-http-client; # Project has been renamed. Added 2022-05-15
>    crispyDoom = crispy-doom; # Added 2023-05-01
> +  cromite = throw "'cromite' has been removed from nixpkgs due to the absence of any committers among its maintainers"; # Added 2025-06-09

Ok I'll stop. 

But I think it was dropped as it was added by a new maintainer that had "temporary interest" in it, rather than blaming the commiters. This situation could've been avoided if someone stopped to think if the package was even a good fit. We have had PRs of browsers with much greater userbase than this that got [merged](https://github.com/NixOS/nixpkgs/pull/347222) and [reverted](https://github.com/NixOS/nixpkgs/pull/360291) and some that [were not allowed in per our unwritten guidelines](https://github.com/NixOS/nixpkgs/pull/332242).
