From: "nonnull-ca" <nonnull-ca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: rtl-sdr-blog
Date: Thu, 04 Apr 2024 13:55:43 +0000
Message-ID: <279621.c2037289211@nixpkgs.nixlore.dev>
In-Reply-To: <279621@nixpkgs.nixlore.dev>
References: <279621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279621#issuecomment-2037289211
X-GitHub-Login: nonnull-ca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What specific modifications are you talking about that the blog driver has done exactly? 

Development of rtl-sdr-blog appears to be ongoing. Here's a list of commits not in upstream: [link](https://github.com/osmocom/rtl-sdr/compare/master...rtlsdrblog:rtl-sdr-blog:master).

Although much of this is e.g. README updates, there are several sets of tweaks not in upstream, e.g. [l-band lock optimizations](https://github.com/osmocom/rtl-sdr/commit/d80421b53702f6ad611685edc1ad57ec6474940b). Looking at these, they appear to largely be band-specific, so it's entirely possible you happened to test in a band that does not require said tweaks.

At the time of the original ticket upstream rtl-sdr was flat-out not working for my application (`rtl_433`) - by which I mean it 'worked' but did not pick up anything. This may have changed in the meantime; I don't know (and I'd prefer not to take down my automation setup to be able to test).
