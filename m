From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 13 Jul 2024 16:33:48 +0000
Message-ID: <307880.rc1676854876@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.f02b50ba18e5@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.f02b50ba18e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1676854876
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/meson.build b/pkgs/by-name/ld/ld64/meson.build
> @@ -0,0 +1,249 @@
> [...]
> +        'src/mach_o/ExportsTrie.cpp',
> +    ],
> +)
> +install_man('doc/man/man1/ld-classic.1')
> +
> +# Extra tools
> +dwarfdump = executable(
> +    f'@target_prefix@unwinddump',

I think you wanted to fix this? https://github.com/NixOS/nixpkgs/pull/326703#issuecomment-2226754388
