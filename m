From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vst2-sdk: init at 2018-06-11
Date: Sat, 25 Jan 2025 09:10:19 +0000
Message-ID: <376433.rc1929509204@nixpkgs.nixlore.dev>
In-Reply-To: <376433.rc1928947535@nixpkgs.nixlore.dev>
References: <376433@nixpkgs.nixlore.dev> <376433.rc1928947535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376433#discussion_r1929509204
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vst-sdk/package.nix b/pkgs/by-name/vs/vst-sdk/package.nix
> @@ -0,0 +1,15 @@
> +{
> +  lib,
> +  fetchzip,
> +}:
> +fetchzip rec {
> +  name = "vst-sdk-${version}";  # cannot be `pname`, as `fetchzip` expects `name`
> +  version = "2018-06-11";

AFAIK, Stienberg wants to move everyone to VST3 nowadays, and its incredibly hard to get your hands on the original VST2 SDK. 

This is why we have to do the whole archive.org thing, because they tried remove the VST2 SDK from the internet at one point.

We're probably fine though.
