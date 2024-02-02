From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adtool: unbreak it
Date: Fri, 02 Feb 2024 15:09:12 +0000
Message-ID: <278676.c1924069791@nixpkgs.nixlore.dev>
In-Reply-To: <278676@nixpkgs.nixlore.dev>
References: <278676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278676#issuecomment-1924069791
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Controlling industrial machinery in an air-gapped environment? Might be your only option

Sure, but such a use-case doesn't qualify for inclusion into a distribution. With that reasoning you could keep (almost) any package in nixpkgs, including python2.

If you need to use that tool, that's perfectly fine, I don't mind. My point is that I'm not convinced that this should be part of nixpkgs then.

> Did you raise it elsewhere? If not, I’ll go ahead.

I asked in the NixOS security discussion Matrix channel, but didn't get an answer there, so go ahead.

Part of my reservation is that we'd probably set a precedence with this patch that might bite us in the future. So yeah, discussing this in general and not about this package in particular is a good way forward.
