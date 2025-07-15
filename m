From: "imran-iq" <imran-iq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Tue, 15 Jul 2025 21:24:02 +0000
Message-ID: <395169.c3075736597@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-3075736597
X-GitHub-Login: imran-iq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I uncommented emacs in my personal flake today and I have installed and working (afaict) with native compilation

```
❯ which emacs
/Users/imran/.nix-profile/bin/emacs
```

```
system-configuration-features is a variable defined in ‘C source code’.

Its value is
"ACL GLIB GMP GNUTLS JPEG LIBXML2 MODULES NATIVE_COMP NOTIFY KQUEUE NS PDUMPER PNG RSVG SQLITE3 THREADS TIFF TOOLKIT_SCROLL_BARS TREE_SITTER WEBP XIM ZLIB"
```
