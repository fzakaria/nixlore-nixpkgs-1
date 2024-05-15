From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 124.0.6367.201 -> 125.0.6422.60
Date: Wed, 15 May 2024 13:12:03 +0000
Message-ID: <311923.rc1601620195@nixpkgs.nixlore.dev>
In-Reply-To: <311923.patch.b85faff72369@nixpkgs.nixlore.dev>
References: <311923@nixpkgs.nixlore.dev> <311923.patch.b85faff72369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311923#discussion_r1601620195
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -64,7 +64,7 @@ let
>  
>  in stdenv.mkDerivation (finalAttrs: {
>    pname = "google-chrome";
> -  version = "124.0.6367.201";
> +  version = "124.0.6367.207";

Did you forget to update the hash?
