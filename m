From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: 0.22.5 -> 0.25
Date: Mon, 23 Jun 2025 18:58:05 +0000
Message-ID: <405793.c2997627913@nixpkgs.nixlore.dev>
In-Reply-To: <405793@nixpkgs.nixlore.dev>
References: <405793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405793#issuecomment-2997627913
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also `wavpack`:

```
$ nix build --no-link -f. wavpack
...
wavpack> autoreconf: running: /nix/store/sx2zgafk3wnx7pn7ij9yaqm63acpi0c9-autoconf-2.72/bin/autoconf --force
wavpack> configure.ac:64: error: possibly undefined macro: AM_ICONV
wavpack>       If this token and others are legitimate, please use m4_pattern_allow.
wavpack>       See the Autoconf documentation.
```

And `xdg-user-dirs`:

```
$ nix build --no-link -f. xdg-user-dirs -L
...
xdg-user-dirs> configure.ac:17: error: possibly undefined macro: AM_ICONV
xdg-user-dirs>       If this token and others are legitimate, please use m4_pattern_allow.
xdg-user-dirs>       See the Autoconf documentation.
xdg-user-dirs> configure.ac:23: error: possibly undefined macro: AM_GNU_GETTEXT
```
