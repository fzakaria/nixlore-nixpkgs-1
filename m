From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_fontconfig:_2.14.2_=E2=86=92_2.15.0?=
Date: Sun, 31 Dec 2023 01:19:08 +0000
Message-ID: <277627.c1872641774@nixpkgs.nixlore.dev>
In-Reply-To: <277627@nixpkgs.nixlore.dev>
References: <277627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277627#issuecomment-1872641774
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried looking into [porting this to Meson](https://github.com/NixOS/nixpkgs/pull/277821) again and it mostly works but docs would require SGML toolchain. I opened a [MR upstream](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/merge_requests/304) attempting to modernize it.
