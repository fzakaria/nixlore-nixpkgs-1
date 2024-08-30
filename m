From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Fri, 30 Aug 2024 19:59:04 +0000
Message-ID: <338264.rc1739361252@nixpkgs.nixlore.dev>
In-Reply-To: <338264.patch.097532a3ccd2@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev> <338264.patch.097532a3ccd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#discussion_r1739361252
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -117,8 +100,126 @@ let
>        unzip
>        which
>        zip
> +      runJdk

this might not be necessary (was from an attempt to wrap the bootstrap Bazel with `JAVA_HOME`)
