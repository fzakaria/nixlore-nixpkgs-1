From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: fix darwin build, use openvdb 12; openvdb_11: drop
Date: Sat, 03 May 2025 13:43:25 +0000
Message-ID: <403854.rc2072398154@nixpkgs.nixlore.dev>
In-Reply-To: <403854.rc2072380054@nixpkgs.nixlore.dev>
References: <403854@nixpkgs.nixlore.dev> <403854.rc2072380054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403854#discussion_r2072398154
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -432,7 +424,6 @@ stdenv'.mkDerivation (finalAttrs: {
>        "x86_64-linux"
>        "aarch64-darwin"
>      ];
> -    broken = stdenv.hostPlatform.isDarwin; # fails due to too-old SDK, using newer SDK fails to compile

Yes, it works on x86_64-darwin. See: https://github.com/yzx9/nixpkgs-review-gha/actions/runs/14810917074/job/41585468090#step:10:19
