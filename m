From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Tue, 09 Jul 2024 01:44:19 +0000
Message-ID: <307880.rc1669530338@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.9f68d60b5c2a@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.9f68d60b5c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1669530338
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctools/meson.build b/pkgs/by-name/cc/cctools/meson.build
> @@ -0,0 +1,606 @@
> [...]
> +as_i386 = executable(
> +    'as-i386',
> +    c_args : [
> +        '-DI386',
> +        '-Di486',
> +        '-Di586',
> +        '-Di686',
> +        '-DNeXT_MOD'

I didn't see `NeXT_MOD` in https://github.com/apple-oss-distributions/cctools/blob/main/cctools.xcodeproj/project.pbxproj
