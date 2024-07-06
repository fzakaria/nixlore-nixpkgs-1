From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 23:16:37 +0000
Message-ID: <307880.rc1667491988@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667489268@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667489268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667491988
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctools/meson.build b/pkgs/by-name/cc/cctools/meson.build
> @@ -0,0 +1,602 @@
> +# Build settings based on the upstream Xcode project.
> +# See: https://github.com/apple-oss-distributions/cctools/blob/main/cctools.xcodeproj/project.pbxproj

Once cctools and ld64 are packaged, I’d just check the diff to see if any changes need to be made.

It’s not great, but dealing with xcbuild and Xcode project files is worse. I’ve wasted so much of my time on it with MoltenVK. I also tried using the project files for libiconv, and the dylibs built by xcbuild were all messed up. I have very little patience for dealing with it anymore, so my default now is not to even bother with them.
