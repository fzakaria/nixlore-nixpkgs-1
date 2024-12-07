From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-open-capture: init at unstable-2023-24-19, use in rtabmap, add myself as rtabmap maintainer
Date: Sat, 07 Dec 2024 17:23:38 +0000
Message-ID: <362858.rc1874536494@nixpkgs.nixlore.dev>
In-Reply-To: <362858.rc1874535040@nixpkgs.nixlore.dev>
References: <362858@nixpkgs.nixlore.dev> <362858.rc1874535040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362858#discussion_r1874536494
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-open-capture/package.nix b/pkgs/by-name/ze/zed-open-capture/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pkg-config,
> +  fetchFromGitHub,
> +  withExamples ? false,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "zed-open-capture";
> +  version = "unstable-2023-24-19";

Thanks and done.
