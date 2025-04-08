From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't find xdg-desktop-portal
Date: Tue, 08 Apr 2025 08:31:14 +0000
Message-ID: <359533.c2785657507@nixpkgs.nixlore.dev>
In-Reply-To: <359533@nixpkgs.nixlore.dev>
References: <359533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2785657507
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now prepared a [pull request](https://github.com/NixOS/nixpkgs/pull/397036) that wraps Zoom in buildFHSEnv and incorporates [the most recent updates](https://github.com/NixOS/nixpkgs/pull/393649).  I might also fix `xdg-desktop-portal` compatibility, but I cannot test that myself.
