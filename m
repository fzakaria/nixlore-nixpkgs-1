From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argyllcms: 3.0.2 -> 3.1.0
Date: Sat, 02 Dec 2023 12:59:23 +0000
Message-ID: <271634.c1837143025@nixpkgs.nixlore.dev>
In-Reply-To: <271634@nixpkgs.nixlore.dev>
References: <271634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271634#issuecomment-1837143025
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Single `xdg-desktop-portal-gtk` failure is an unrelated test failure, probably a flaky test:

```
 8/28 xdg-desktop-portal:portals / test-portals-inhibit               ERROR            2.66s   killed by signal 6 SIGABRT
>>> XDP_UNINSTALLED=1 XDG_CURRENT_DESKTOP=test XDG_DATA_DIRS=/build/source/build/tests/share G_DEBUG=gc-friendly G_TEST_SRCDIR=/build/source/tests G_TEST_BUILDDIR=/build/source/build/tests MALLOC_PERTURB_=103 /build/source/build/tests/test-portals --verbose --keep-going --tap -p /portal/inhibit
```
