From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] glibc: 2.40-66 -> 2.42-47
Date: Sun, 16 Mar 2025 22:19:41 +0000
Message-ID: <379542.c2727680024@nixpkgs.nixlore.dev>
In-Reply-To: <379542@nixpkgs.nixlore.dev>
References: <379542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379542#issuecomment-2727680024
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`webkitgtk` also fails the build against `glibc-2.41`. That is fixed by a `gobject-introspection` backport:
- https://github.com/NixOS/nixpkgs/pull/390512
