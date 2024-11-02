From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidjson: move to by-name, reformat
Date: Sat, 02 Nov 2024 19:52:36 +0000
Message-ID: <353136.rc1826740995@nixpkgs.nixlore.dev>
In-Reply-To: <353136.patch.18ea4d347856@nixpkgs.nixlore.dev>
References: <353136@nixpkgs.nixlore.dev> <353136.patch.18ea4d347856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353136#discussion_r1826740995
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapidjson/package.nix b/pkgs/by-name/ra/rapidjson/package.nix
> @@ -74,6 +75,10 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "http://rapidjson.org/";
>      license = licenses.mit;
>      platforms = platforms.unix;
> -    maintainers = with maintainers; [ dotlambda Madouura tobim ];

suggestion: remove the `with lib;` from meta. and add `lib.` for license, platforms and maintainers
