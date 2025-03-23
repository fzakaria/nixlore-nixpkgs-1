From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk: replace jdk23 with jdk24
Date: Sun, 23 Mar 2025 11:24:54 +0000
Message-ID: <391811.c2746156360@nixpkgs.nixlore.dev>
In-Reply-To: <391811@nixpkgs.nixlore.dev>
References: <391811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391811#issuecomment-2746156360
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I've said elsewhere, I don't think non-LTS JDKs should be removed in the exact same commit in which the new ones are added.

I [see](https://github.com/NixOS/nixpkgs/pull/344544/files#r1837167932).

TBH, I think it's kind of what a project signs up for by relying on a non-LTS Java version. I think we're already shipping too many JDK packages in nixpkgs. I would prefer it if some of the more esoteric ones ([including EA ones](#368598) would be available as flakes instead of in nixpkgs itself - but that is currently not easy.
