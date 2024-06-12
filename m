From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDotnetModule: allow fetching nuget dependencies at compile time
Date: Wed, 12 Jun 2024 04:05:01 +0000
Message-ID: <314990.rc1635784252@nixpkgs.nixlore.dev>
In-Reply-To: <314990.patch.5a573fbe06ca@nixpkgs.nixlore.dev>
References: <314990@nixpkgs.nixlore.dev> <314990.patch.5a573fbe06ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314990#discussion_r1635784252
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -136,6 +136,7 @@ mkCommon type rec {
>  
>    passthru = {
>      inherit icu;
> +    packages_list = packages;

Wasn't sure how to get the list of projects so I just readded this since the previous pr did that. If there's a better way do get the packages already retrieved from dotnet, then we can change this.
