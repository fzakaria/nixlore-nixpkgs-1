From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 23:01:01 +0000
Message-ID: <307880.rc1667489268@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.9f68d60b5c2a@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.9f68d60b5c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667489268
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctools/meson.build b/pkgs/by-name/cc/cctools/meson.build
> @@ -0,0 +1,602 @@
> +# Build settings based on the upstream Xcode project.
> +# See: https://github.com/apple-oss-distributions/cctools/blob/main/cctools.xcodeproj/project.pbxproj

needing to keep the sources and perhaps build flags in synced with the meson and project.pbxproj seems like a possible pain point.

are there tools available to dump project.pbxproj data? being able to run `the-tool --project as --sources project.pbxproj` and `the-tool -project as --compiler-flags project.pbxproj` would be helpful for reviewers and future updates. not suggesting this needs to be written for this PR (or at all).
