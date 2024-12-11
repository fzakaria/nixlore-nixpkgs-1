From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] organicmaps: fix rendering issue
Date: Wed, 11 Dec 2024 06:36:05 +0000
Message-ID: <363616.rc1879426332@nixpkgs.nixlore.dev>
In-Reply-To: <363616.rc1878785543@nixpkgs.nixlore.dev>
References: <363616@nixpkgs.nixlore.dev> <363616.rc1878785543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363616#discussion_r1879426332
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
> +    (fetchpatch {
> +      url = "https://github.com/organicmaps/organicmaps/commit/6a2e3e9f9f8a745cc2759a8ac8e429f7bcd648b6.patch";

Done
