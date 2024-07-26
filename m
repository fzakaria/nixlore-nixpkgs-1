From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hardinfo2: init at 2.2.4
Date: Fri, 26 Jul 2024 18:31:41 +0000
Message-ID: <330051.c2253272138@nixpkgs.nixlore.dev>
In-Reply-To: <330051@nixpkgs.nixlore.dev>
References: <330051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330051#issuecomment-2253272138
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From https://github.com/NixOS/nixpkgs/issues/323355#issuecomment-2251864309:
> No sure why, I get a segfault while trying to use hardinfo2

Might be missing some "GNOME" deps; I run on GNOME and have no segfault. However, the UI is fairly empty -- doesn't seem functional.

(Btw, I also started writing an expression. It's smaller than this (less complete), and fetches hardinfo2 source from a local tree where I started making changes/build fixes, with plans of upstreaming. I stopped working on it when I noticed the "empty" UI -- similar to what this PR produces.)
