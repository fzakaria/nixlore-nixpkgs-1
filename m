From: "d1egoaz" <d1egoaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Mon, 07 Jul 2025 06:14:19 +0000
Message-ID: <395169.c3043599654@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-3043599654
X-GitHub-Login: d1egoaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed `libarchive v3.8.0` is now available on the stable/unstable channels: https://search.nixos.org/packages?channel=unstable&show=libarchive&from=0&size=50&sort=relevance&type=packages&query=libarchive

- https://github.com/NixOS/nixpkgs/blob/1fd8bada0b6117e6c7eb54aad5813023eed37ccb/pkgs/by-name/li/libarchive/package.nix#L36
- https://github.com/NixOS/nixpkgs/pull/409300

I have re-enabled `withNativeCompilation = true:`, and Emacs installed successfully with native compilation 🎉 

```
system-configuration-features is a variable defined in emacs.c.

Value
"ACL GLIB GMP GNUTLS JPEG LIBXML2 MODULES NATIVE_COMP NOTIFY KQUEUE NS PDUMPER PNG RSVG SQLITE3 THREADS TIFF TOOLKIT_SCROLL_BARS TREE_SITTER WEBP XIM ZLIB"
```
