From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iproute2: fix building for musl with GCC 14
Date: Mon, 16 Sep 2024 11:20:59 +0000
Message-ID: <342002.c2352642303@nixpkgs.nixlore.dev>
In-Reply-To: <342002@nixpkgs.nixlore.dev>
References: <342002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342002#issuecomment-2352642303
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg failed on aarch64-linux because libaom is currently broken in staging due to a GCC ICE, which I have [reported](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=116737).  We're discussing what to do about it in #staging:nixos.org.
