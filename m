From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] virtualbox: 7.1.4 -> 7.1.6a
Date: Fri, 31 Jan 2025 15:09:07 +0000
Message-ID: <378195.r2587034371@nixpkgs.nixlore.dev>
In-Reply-To: <378195@nixpkgs.nixlore.dev>
References: <378195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378195#pullrequestreview-2587034371
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Quick test after cherry-picking the commit onto [current `nixos-24.11`](https://github.com/NixOS/nixpkgs/tree/59e618d90c065f55ae48446f307e8c09565d5ab0), with Plasma5/X11 in host and guest:

* VM boots fine
* shared folder read and write works
* shared clipboard works
* automatic guest screen resizing works

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
