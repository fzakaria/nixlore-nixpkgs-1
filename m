From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.python-lsp-server
Date: Thu, 11 Apr 2024 06:35:19 +0000
Message-ID: <303272.c2049014207@nixpkgs.nixlore.dev>
In-Reply-To: <303272@nixpkgs.nixlore.dev>
References: <303272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303272#issuecomment-2049014207
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: dbus-python-1.2.18 not supported for interpreter python3.12

`dbus-python` still uses [`distutils`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/dbus-python/default.nix#L8-L9). [1.4.0](https://gitlab.freedesktop.org/dbus/dbus-python/-/blob/master/NEWS) is not released.
