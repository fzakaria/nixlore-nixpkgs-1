From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mobilizon: use Elixir 1.15
Date: Tue, 07 Nov 2023 13:08:21 +0000
Message-ID: <266035.rc1384886450@nixpkgs.nixlore.dev>
In-Reply-To: <266035.rc1384726518@nixpkgs.nixlore.dev>
References: <266035@nixpkgs.nixlore.dev> <266035.rc1384726518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266035#discussion_r1384886450
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6030,8 +6030,6 @@ with pkgs;
>    moar = callPackage ../tools/misc/moar { };
>  
>    mobilizon = callPackage ../servers/mobilizon {
> -    elixir = elixir_1_14;

I see both your points, pushed the pin!
