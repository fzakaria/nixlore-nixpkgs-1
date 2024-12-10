From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] organicmaps: fix rendering issue
Date: Tue, 10 Dec 2024 15:09:44 +0000
Message-ID: <363616.rc1878282237@nixpkgs.nixlore.dev>
In-Reply-To: <363616.rc1878263768@nixpkgs.nixlore.dev>
References: <363616@nixpkgs.nixlore.dev> <363616.rc1878263768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363616#discussion_r1878282237
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/organicmaps/default.nix b/pkgs/applications/misc/organicmaps/default.nix
> @@ -40,6 +41,14 @@ in stdenv.mkDerivation rec {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    # Fix for https://github.com/organicmaps/organicmaps/issues/7838

What's the problem with fetchpatch? I would really like to avoid fetching 4 separate commits just for this tiny patch.
