From: "Sakooooo" <Sakooooo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unnamed-sdvx-clone: init at 0.6.0
Date: Sun, 29 Sep 2024 17:14:07 +0000
Message-ID: <345325.rc1780090970@nixpkgs.nixlore.dev>
In-Reply-To: <345325.rc1780089695@nixpkgs.nixlore.dev>
References: <345325@nixpkgs.nixlore.dev> <345325.rc1780089695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345325#discussion_r1780090970
X-GitHub-Login: Sakooooo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unnamed-sdvx-clone/package.nix b/pkgs/by-name/un/unnamed-sdvx-clone/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    rapidjson
> +  ];
> +
> +  # FIXME: Set new commit hash when updating
> +  cmakeFlags = [
> +    "-DUSE_SYSTEM_CPR=ON"
> +    "-DCMAKE_BUILD_TYPE=Release"
> +    "-DGIT_COMMIT=260b050569413a04db9d437c5158d2a032873ad6"

looks like its pointless since it checks releases instead if GIT_COMMIT isnt defined
