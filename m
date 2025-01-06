From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [BUG] qt6.qtwebengine missing opus codecs
Date: Mon, 06 Jan 2025 19:17:55 +0000
Message-ID: <363604.c2573754289@nixpkgs.nixlore.dev>
In-Reply-To: <363604@nixpkgs.nixlore.dev>
References: <363604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363604#issuecomment-2573754289
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is somewhat related to https://gitlab.archlinux.org/archlinux/packaging/packages/qt6-webengine/-/issues/2, looking for workarounds.

Edit: yes indeed, this issue originally only mentioned mp3, which is a regression fixed in qt 6.8.1. Now that mp3 audio tags work well, everything opus related is still left broken for unrelated reasons.
