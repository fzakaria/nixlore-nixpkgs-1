From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gprename: init at 20230429
Date: Sun, 31 Dec 2023 15:06:46 +0000
Message-ID: <277935.c1872970822@nixpkgs.nixlore.dev>
In-Reply-To: <277935@nixpkgs.nixlore.dev>
References: <277935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277935#issuecomment-1872970822
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build inside nixpkgs-review crashes:
```
GLib-GObject-CRITICAL **: g_boxed_type_register_static: assertion 'g_type_from_name (name) == 0' failed at /nix/store/fx9hkrym88ahxkibcqnkl8907vakbqvg-perl-5.38.2/lib/perl5/5.38.2/x86_64-linux-thread-multi/DynaLoader.pm line 223.
GLib-GObject-CRITICAL **: g_boxed_type_register_static: assertion 'g_type_from_name (name) == 0' failed at /nix/store/fx9hkrym88ahxkibcqnkl8907vakbqvg-perl-5.38.2/lib/perl5/5.38.2/x86_64-linux-thread-multi/DynaLoader.pm line 223.
GLib-GObject-CRITICAL **: g_boxed_type_register_static: assertion 'g_type_from_name (name) == 0' failed at /nix/store/fx9hkrym88ahxkibcqnkl8907vakbqvg-perl-5.38.2/lib/perl5/5.38.2/x86_64-linux-thread-multi/DynaLoader.pm line 223.
GLib-GObject-CRITICAL **: g_boxed_type_register_static: assertion 'g_type_from_name (name) == 0' failed at /nix/store/fx9hkrym88ahxkibcqnkl8907vakbqvg-perl-5.38.2/lib/perl5/5.38.2/x86_64-linux-thread-multi/DynaLoader.pm line 223.

(.gprename-wrapped:197050): Gtk-CRITICAL **: 16:05:17.931: gtk_tree_store_get_value: assertion 'VALID_ITER (iter, tree_store)' failed
[gperl_sv_from_value] FIXME: unhandled type - 0 ((null) fundamental for (null))
```
