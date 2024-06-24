From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.25.0 -> 1.26.0
Date: Mon, 24 Jun 2024 00:07:25 +0000
Message-ID: <317826.c2185372245@nixpkgs.nixlore.dev>
In-Reply-To: <317826@nixpkgs.nixlore.dev>
References: <317826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317826#issuecomment-2185372245
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you want prev.libinput.overrideAttrs, not pkgs.libinput.overrideAttrs.

Yeah, you are right. I'm really not too familiar with how overlays work. I wonder what's causing the difference, since both package imports are the same, so the libs shouldn't otherwise change. Anyway the change works, so we can merge this, sorry for holding it up so long.
