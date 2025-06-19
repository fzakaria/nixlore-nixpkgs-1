From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdwarf: 0.11.1 -> 2.0.0, cpptrace: 0.8.3 -> 1.0.1
Date: Thu, 19 Jun 2025 19:25:47 +0000
Message-ID: <418194.rc2157555167@nixpkgs.nixlore.dev>
In-Reply-To: <418194.patch.0bb4a5ea7f3a@nixpkgs.nixlore.dev>
References: <418194@nixpkgs.nixlore.dev> <418194.patch.0bb4a5ea7f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418194#discussion_r2157555167
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpptrace/0001-Use-libdwarf-2-as-the-base-include-path.patch b/pkgs/by-name/cp/cpptrace/0001-Use-libdwarf-2-as-the-base-include-path.patch
> @@ -0,0 +1,51 @@
> [...]
> +@@ -10,8 +10,8 @@
> + #include <type_traits>
> +
> + #ifdef CPPTRACE_USE_NESTED_LIBDWARF_HEADER_PATH
> +- #include <libdwarf/libdwarf.h>
> +- #include <libdwarf/dwarf.h>
> ++ #include <libdwarf-2/libdwarf.h>
> ++ #include <libdwarf-2/dwarf.h>

Will probably yeet a similar fix upstream. I'm fine with vendoring it for now.
