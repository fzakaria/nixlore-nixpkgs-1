From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_nixos/doc:_Add_chapter_=E2=80=9Cnecessary_syste?= =?utf-8?q?m_state=E2=80=9D?=
Date: Tue, 12 Dec 2023 14:55:54 +0000
Message-ID: <273384.c1852197702@nixpkgs.nixlore.dev>
In-Reply-To: <273384@nixpkgs.nixlore.dev>
References: <273384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273384#issuecomment-1852197702
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the URLs for the missing systemd manpages (and in fact, all systemd manpages, with a quick&dirty ZSH script)
... along with a Python tool to check all URLs are valid, which I ~~can split off to a separate PR if that's preferred.~~ split into #273773
