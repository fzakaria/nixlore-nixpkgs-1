From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Mon, 10 Jun 2024 01:15:34 +0000
Message-ID: <317772.c2157006018@nixpkgs.nixlore.dev>
In-Reply-To: <317772@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#issuecomment-2157006018
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although I'm not sure about backporting because of [#317772 (comment)](https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1632475729). Everything else sounds good to backport though.

Hm, fair. I wouldn't personally care, because our flake outputs *definitely* should not be stable API *especially* if they are obviously busted, and anyhow, it is certainly in the window of time where people are very much actively migrating and so I would have very little shame about just doing it.
