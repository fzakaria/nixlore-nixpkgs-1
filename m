From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Fri, 26 Apr 2024 22:41:21 +0000
Message-ID: <301354.rc1581592202@nixpkgs.nixlore.dev>
In-Reply-To: <301354.rc1581573028@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.rc1581573028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581592202
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libiconv-darwin/meson.build b/pkgs/by-name/li/libiconv-darwin/meson.build
> @@ -0,0 +1,303 @@
> [...]
> +esdbdir = prefix_datadir / 'i18n/esdb'
> +csmapperdir = prefix_datadir / 'i18n/csmapper'
> +
> +
> +# Libraries
> +libcharset = library(
> +    'charset',
> +    darwin_versions : '1',

https://mesonbuild.com/Reference-manual_functions.html#library_darwin_versions

It corresponds to the `-compatibility_version` and `-current_version` linker arguments.
