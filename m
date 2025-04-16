From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plutovg: init at 1.0.0
Date: Wed, 16 Apr 2025 13:18:08 +0000
Message-ID: <398966.rc2046920046@nixpkgs.nixlore.dev>
In-Reply-To: <398966@nixpkgs.nixlore.dev>
References: <398966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398966#discussion_r2046920046
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1194,6 +1194,8 @@ with pkgs;
>  
>    inherit (callPackage ../development/libraries/sdbus-cpp { }) sdbus-cpp sdbus-cpp_2;
>  
> +  plutovg = callPackage ../development/libraries/plutovg { };

as mentioned by the nixpkgs-vet ci, please move this to pkgs/by-name instead
