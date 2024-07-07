From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sun, 07 Jul 2024 00:50:38 +0000
Message-ID: <307880.rc1667512664@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667489268@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667489268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667512664
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctools/meson.build b/pkgs/by-name/cc/cctools/meson.build
> @@ -0,0 +1,602 @@
> +# Build settings based on the upstream Xcode project.
> +# See: https://github.com/apple-oss-distributions/cctools/blob/main/cctools.xcodeproj/project.pbxproj

I think I’ve code-golfed that enough. It now prints the hashes on a mismatch like a FOD. I also added the a Meson option for cctools to take a target prefix.
