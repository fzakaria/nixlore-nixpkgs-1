From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: 0.23.17 -> 0.24.2
Date: Sat, 29 Mar 2025 15:50:44 +0000
Message-ID: <394342.rc2019833965@nixpkgs.nixlore.dev>
In-Reply-To: <394342.rc2019830169@nixpkgs.nixlore.dev>
References: <394342@nixpkgs.nixlore.dev> <394342.rc2019830169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394342#discussion_r2019833965
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/Revert-lib-yajl-drop-yajl-prefix-from-include-paths.patch b/pkgs/servers/mpd/Revert-lib-yajl-drop-yajl-prefix-from-include-paths.patch
> @@ -0,0 +1,88 @@
> [...]
> ++#define YAJL_CALLBACKS_HXX
> +
> + #include "util/Cast.hxx"
> +
> + #include <string_view>
> +
> +-#include <yajl_parse.h>
> ++#include <yajl/yajl_parse.h>

Done!
