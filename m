From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_mongocxx:_3.8.2_=E2=86=92_3.10.2?=
Date: Tue, 09 Jul 2024 09:42:07 +0000
Message-ID: <324374.rc1670147101@nixpkgs.nixlore.dev>
In-Reply-To: <324374.patch.f21d4e7004ae@nixpkgs.nixlore.dev>
References: <324374@nixpkgs.nixlore.dev> <324374.patch.f21d4e7004ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324374#discussion_r1670147101
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mongocxx/default.nix b/pkgs/development/libraries/mongocxx/default.nix
> @@ -49,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Official C++ client library for MongoDB";
>      homepage = "http://mongocxx.org";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ adriandole ];
> +    maintainers = with maintainers; [ adriandole vcele ];
>      pkgConfigModules = [ "libmongocxx" "libbsoncxx" ];
>      platforms = platforms.all;
>      badPlatforms = [ "x86_64-darwin" ]; # needs sdk >= 10.14

You can override in top-level: `stdenv = darwin.apple_sdk_11_0.stdenv`
