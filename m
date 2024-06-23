From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dwarfs:_0.7.5_=E2=86=92_0.9.9?=
Date: Sun, 23 Jun 2024 15:28:51 +0000
Message-ID: <312656.rc1650100776@nixpkgs.nixlore.dev>
In-Reply-To: <312656.patch.24d3f81575f4@nixpkgs.nixlore.dev>
References: <312656@nixpkgs.nixlore.dev> <312656.patch.24d3f81575f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312656#discussion_r1650100776
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -1,50 +1,54 @@
> [...]
> +  inherit pname version;
>    src = fetchFromGitHub {
>      owner = "mhx";
>      repo = "dwarfs";
> -    rev = "v${version}";
> +    rev = "refs/tags/v${version}";
>      fetchSubmodules = true;
>      hash = "sha256-Zzm2SaFR31TBBMDfgJulVbqsJBh1He2wBFzHRC/c5vg=";

The `version` was bumped but the `hash` is unchanged.

So this is really building the old version!
