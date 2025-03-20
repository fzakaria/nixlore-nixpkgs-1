From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openexr: change default version from 2 to 3
Date: Thu, 20 Mar 2025 16:24:03 +0000
Message-ID: <367406.rc2006022021@nixpkgs.nixlore.dev>
In-Reply-To: <367406.rc1925827924@nixpkgs.nixlore.dev>
References: <367406@nixpkgs.nixlore.dev> <367406.rc1925827924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367406#discussion_r2006022021
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10186,9 +10185,8 @@ with pkgs;
>  
>    opencv = opencv4;
>  
> -  openexr = openexr_2;
> -  openexr_2 = callPackage ../development/libraries/openexr { };

As you choose to preserve `openexr_2` with an insecure mark, the above suggestion about placing `openexr_2` inside `aliases.nix` is no longer valid.
