From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] router: add updateScript and testVersion
Date: Thu, 13 Nov 2025 08:46:00 +0000
Message-ID: <336943.rc2522365225@nixpkgs.nixlore.dev>
In-Reply-To: <336943.rc1838152732@nixpkgs.nixlore.dev>
References: <336943@nixpkgs.nixlore.dev> <336943.rc1838152732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336943#discussion_r2522365225
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/router/package.nix b/pkgs/by-name/ro/router/package.nix
> @@ -39,6 +42,14 @@ rustPlatform.buildRustPackage rec {
>      "-- --skip=query_planner::tests::missing_typename_and_fragments_in_requires"
>    ];
>  
> +  passthru = {
> +    updateScript = gitUpdater {

Fixed, thanks!
