From: "oliverpool" <oliverpool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: illegal instruction crash when trying to screen share on wayland+pipewire system
Date: Tue, 15 Apr 2025 12:34:01 +0000
Message-ID: <390975.c2804903749@nixpkgs.nixlore.dev>
In-Reply-To: <390975@nixpkgs.nixlore.dev>
References: <390975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390975#issuecomment-2804903749
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI archlinux backported the upstream fix:

https://chromium-review.googlesource.com/c/chromium/src/+/6421030

https://gitlab.archlinux.org/archlinux/packaging/packages/chromium/-/commit/f1ed0fe3bd44a7d8d05fca1befa49710d760436a
