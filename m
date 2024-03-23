From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.9.1 -> 0.10.1, ongoing cross fixes
Date: Sat, 23 Mar 2024 00:36:42 +0000
Message-ID: <297626.rc1536460438@nixpkgs.nixlore.dev>
In-Reply-To: <297626.patch.bbd4b0624689@nixpkgs.nixlore.dev>
References: <297626@nixpkgs.nixlore.dev> <297626.patch.bbd4b0624689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297626#discussion_r1536460438
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/README.md b/pkgs/development/misc/resholve/README.md
> @@ -87,6 +87,7 @@ resholve.mkDerivation rec {
>      license = licenses.asl20;
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ hyzual anthonyroussel ];
> +    mainProgram = "dgoss";

This is just an update to an auto-generated markdown file.
