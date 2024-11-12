From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] router: add updateScript and testVersion
Date: Tue, 12 Nov 2024 13:59:45 +0000
Message-ID: <336943.rc1838152732@nixpkgs.nixlore.dev>
In-Reply-To: <336943.patch.113cefaddcbe@nixpkgs.nixlore.dev>
References: <336943@nixpkgs.nixlore.dev> <336943.patch.113cefaddcbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336943#discussion_r1838152732
X-GitHub-Login: FliegendeWurst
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

Does not update cargoHash. I think you already fixed this in some of your other PRs :)
