From: "jonocodes" <jonocodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ticktick: add arm package
Date: Fri, 21 Mar 2025 04:12:52 +0000
Message-ID: <391709.rc2006816888@nixpkgs.nixlore.dev>
In-Reply-To: <391709.rc2006699263@nixpkgs.nixlore.dev>
References: <391709@nixpkgs.nixlore.dev> <391709.rc2006699263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391709#discussion_r2006816888
X-GitHub-Login: jonocodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/ticktick/package.nix b/pkgs/by-name/ti/ticktick/package.nix
> @@ -72,7 +80,10 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://ticktick.com/home/";
>      license = licenses.unfree;
>      maintainers = with maintainers; [ hbjydev ];

Sure.
https://github.com/NixOS/nixpkgs/pull/391731

I have personally run this on x86 and arm.
