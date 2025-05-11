From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: allow fetching unaccepted changes if the URL is stable
Date: Sun, 11 May 2025 10:02:36 +0000
Message-ID: <401863.rc2083472888@nixpkgs.nixlore.dev>
In-Reply-To: <401863.rc2083421692@nixpkgs.nixlore.dev>
References: <401863@nixpkgs.nixlore.dev> <401863.rc2083421692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401863#discussion_r2083472888
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -517,12 +517,13 @@ In the interest of keeping our maintenance burden and the size of Nixpkgs to a m
> [...]
> +When adding patches in this manner you should be reasonably sure that the used URL is stable. Patches referencing open pull requests will change when the PR is updated and code forges (such as GitHub) usually garbage collect commits that are no longer reachable due to rebases/amends.
> +
>  ### Vendoring patches
>  
>  In the following cases, a `.patch` file _should_ be added to Nixpkgs repository, instead of retrieved:
>  
>  - solves problems unique to packaging in Nixpkgs
> -- is already proposed upstream but not merged yet

it can be misleading. people read it to mean "if it's not even proposed upstream don't vendor" even though that's not what it says of course
