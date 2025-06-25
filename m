From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renderdoc: Fix wayland support
Date: Wed, 25 Jun 2025 20:09:46 +0000
Message-ID: <419973.c3006003554@nixpkgs.nixlore.dev>
In-Reply-To: <419973@nixpkgs.nixlore.dev>
References: <419973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419973#issuecomment-3006003554
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for some reason it tries to rebuild shiboken2 and fails?

```
shiboken2> /build/pyside-setup-opensource-src-5.15.17/sources/shiboken2/libshiboken/pep384impl.h:187:24: error: '_PyLong_AsInt' was not declared in this scope; did you mean PyLong_AsInt'?
shiboken2>   187 | #define _PepLong_AsInt _PyLong_AsInt
shiboken2>       |                        ^~~~~~~~~~~~~
```
