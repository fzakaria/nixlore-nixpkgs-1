From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Fri, 26 Apr 2024 21:57:57 +0000
Message-ID: <301354.rc1581572912@nixpkgs.nixlore.dev>
In-Reply-To: <301354.patch.3157d7286053@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.patch.3157d7286053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581572912
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libiconv-darwin/meson.build b/pkgs/by-name/li/libiconv-darwin/meson.build
> @@ -0,0 +1,303 @@
> [...]
> +    'charset',
> +    darwin_versions : '1',
> +    install : true,
> +    include_directories : ['libcharset'],
> +    sources : [
> +        'libcharset/libcharset.c'
> +    ],
> +    soversion : '1'

This is the lib*.1.dylib?
