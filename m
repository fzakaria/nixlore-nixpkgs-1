From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Tue, 09 Jul 2024 02:19:07 +0000
Message-ID: <307880.rc1669552142@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667581958@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667581958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1669552142
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctools/meson.build b/pkgs/by-name/cc/cctools/meson.build
> @@ -0,0 +1,606 @@
> [...]
> +    'as-x86_64',
> +    c_args : [
> +        '-DI386',
> +        '-Di486',
> +        '-Di586',
> +        '-Di686',
> +        '-DARCH64',
> +        '-DNeXT_MOD'

See above. It’s defined in a separate xcconfig.
