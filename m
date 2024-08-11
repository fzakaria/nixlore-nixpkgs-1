From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Sun, 11 Aug 2024 14:27:19 +0000
Message-ID: <321026.rc1712998193@nixpkgs.nixlore.dev>
In-Reply-To: <321026.rc1712210774@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev> <321026.rc1712210774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#discussion_r1712998193
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -562,6 +562,8 @@ mapAliases ({
>    graalvm11-ce = throw "graalvm11-ce has been removed because upstream dropped support to different JDK versions for each GraalVM release. Please use graalvm-ce instead"; # Added 2023-09-26
>    graalvm17-ce = throw "graalvm17-ce has been removed because upstream dropped support to different JDK versions for each GraalVM release. Please use graalvm-ce instead"; # Added 2023-09-26
>    graalvm19-ce = throw "graalvm19-ce has been removed because upstream dropped support to different JDK versions for each GraalVM release. Please use graalvm-ce instead"; # Added 2023-09-26
> +  graalvmCEPackages = graalvmPackages;
> +  graalvm-ce = graalvmPackages.graalvm-ce;

`graalvm-ce` now lives in `graalvmPackages.graalvm-ce` so  I'm deprecating this old name https://github.com/NixOS/nixpkgs/pull/321026#discussion_r1692035568
