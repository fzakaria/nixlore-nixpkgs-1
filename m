From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] homepage-dashboard: 0.8.8 -> 0.8.9
Date: Mon, 11 Mar 2024 09:04:29 +0000
Message-ID: <294926.rc1519353722@nixpkgs.nixlore.dev>
In-Reply-To: <294926.patch.9744fc28ce74@nixpkgs.nixlore.dev>
References: <294926@nixpkgs.nixlore.dev> <294926.patch.9744fc28ce74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294926#discussion_r1519353722
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/homepage-dashboard/default.nix b/pkgs/servers/homepage-dashboard/default.nix
> @@ -99,12 +86,16 @@ buildNpmPackage rec {
> [...]
> +    tests = {
> +      inherit (nixosTests) homepage-dashboard;
> +    };
> +    updateScript = nix-update-script { };
>    };
>  
>    meta = {
>      description = "A highly customisable dashboard with Docker and service API integrations.";

sorry not related to this PR, but I just noticed that description must not end in a period 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
