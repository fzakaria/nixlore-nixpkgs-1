From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages_6_13.xpadneo
Date: Thu, 23 Jan 2025 15:39:28 +0000
Message-ID: <375591.c2610146420@nixpkgs.nixlore.dev>
In-Reply-To: <375591@nixpkgs.nixlore.dev>
References: <375591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375591#issuecomment-2610146420
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed by #376078, but currently only on master.

We'll still need to wait for a hydra run to bump the `nixpkgs-unstable` & `nixos-unstable` channels: https://nixpk.gs/pr-tracker.html?pr=376078.

I'll leave this open until both channels contain the fix.
