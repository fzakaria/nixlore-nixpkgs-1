From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Sun, 28 Jan 2024 12:48:23 +0000
Message-ID: <270727.c1913585344@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-1913585344
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe they should, can't you otherwise define both environment.etc."/X11/xorg.conf.d/10-evdev.conf" and environment.etc."X11/xorg.conf.d/10-evdev.conf" at the same time? (What would that do?)

I agree that this is not correct.

I decided to fix both in this PR: https://github.com/NixOS/nixpkgs/pull/284508
