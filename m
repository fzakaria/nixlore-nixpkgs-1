From: "luigifab" <luigifab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] awf: 1.4.0 -> 3.0.0
Date: Fri, 20 Jun 2025 11:36:00 +0000
Message-ID: <417475.rc2158751595@nixpkgs.nixlore.dev>
In-Reply-To: <417475.rc2156824388@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev> <417475.rc2156824388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475#discussion_r2158751595
X-GitHub-Login: luigifab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awf-extended/include-paths.patch b/pkgs/by-name/aw/awf-extended/include-paths.patch
> @@ -0,0 +1,38 @@
> [...]
> + bin_PROGRAMS += awf-gtk@GTK2_SUFFIX@
> + awf_gtk@GTK2_SUFFIX@_SOURCES = awf-gtk2.c
> +-awf_gtk@GTK2_SUFFIX@_CPPFLAGS = $(GTK2_CFLAGS) $(LIBNOTIFY_CFLAGS) -I/usr/include/gtk-unix-print-2.0
> ++awf_gtk@GTK2_SUFFIX@_CPPFLAGS = $(GTK2_CFLAGS) $(LIBNOTIFY_CFLAGS) -I@gtk2@/include/gtk-unix-print-2.0
> + awf_gtk@GTK2_SUFFIX@_LDADD = $(GTK2_LIBS) $(LIBNOTIFY_LIBS)
> +-endif
> +\ No newline at end of file
> +++endif

oh yes! sorry
