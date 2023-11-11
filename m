From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-23.05] Firefox 120.0b9 and buildMozillaMach include path hack for dbus-1
Date: Sat, 11 Nov 2023 21:21:37 +0000
Message-ID: <266750.c1806920286@nixpkgs.nixlore.dev>
In-Reply-To: <266750@nixpkgs.nixlore.dev>
References: <266750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266750#issuecomment-1806920286
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I thought so. But why is it not in unstable, then? That branch shows still the old versions at the online package search.

A few days can pass between something committed arriving at the nixos-unstable channel, because it would have to be built by hydra.nixos.org first.

https://nixpk.gs/pr-tracker.html?pr=266735
