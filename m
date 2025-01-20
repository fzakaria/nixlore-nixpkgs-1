From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slimserver: 9.0.0 -> 9.0.1
Date: Mon, 20 Jan 2025 22:55:03 +0000
Message-ID: <375395.rc1922896752@nixpkgs.nixlore.dev>
In-Reply-To: <375395.patch.0ffd9c8aca6c@nixpkgs.nixlore.dev>
References: <375395@nixpkgs.nixlore.dev> <375395.patch.0ffd9c8aca6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375395#discussion_r1922896752
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimserver/package.nix b/pkgs/by-name/sl/slimserver/package.nix
> @@ -51,6 +51,7 @@ perlPackages.buildPerlPackage rec {
>        ArchiveZip
>        AsyncUtil
>        AudioScan
> +      CarpAssert

Not sure how this was missed before, but since they updated it in this release I pulled it in.
