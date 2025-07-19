From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Sat, 19 Jul 2025 23:59:33 +0000
Message-ID: <425068.c3092638812@nixpkgs.nixlore.dev>
In-Reply-To: <425068@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#issuecomment-3092638812
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit worried about the effects of not having a formatter on stable that reflects the Nixpkgs formatting, not just for Nixpkgs but also for third-party projects with less elaborate pinning mechanisms in CI.

Agreed. My thinking is: the protocol in place (proper timely deprecation notice, etc) serves us well for most packages, but this is a special case, because it directly affects how contributors to nixpkgs and the rest of the nix ecosystem will happen. I think that, in this case, making the change in _both_ unstable and stable as quickly as possible will in fact minimize the impact, even if it causes some disruption.

I'd say, let's think this through before commiting to a standard deprecation cycle, lest we are in for a few months of chaos & madness¹, before the next stable release.

¹: I'm exaggerating, of course, but I'm really afraid of the split-brain experience we might have.

At any rate, sorry if I'm missing something obvious, just humbly trying to contribute to this awesome project. <3
