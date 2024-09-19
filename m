From: "BrainWart" <BrainWart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: add packages.lock.json support
Date: Thu, 19 Sep 2024 02:12:47 +0000
Message-ID: <342670.rc1766052385@nixpkgs.nixlore.dev>
In-Reply-To: <342670.rc1764219466@nixpkgs.nixlore.dev>
References: <342670@nixpkgs.nixlore.dev> <342670.rc1764219466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342670#discussion_r1766052385
X-GitHub-Login: BrainWart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
> @@ -24,6 +25,21 @@ let
>          [ nugetDeps ]
>        else if lib.isList nugetDeps then
>          nugetDeps
> +      else if nugetDepsIsLockFile then

Sounds good. I'll go with `nugetLockFile` in the next attempt.
