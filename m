From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platomov-cpumicrocodes: init at 0-unstable-2025-05-12
Date: Mon, 02 Jun 2025 12:28:45 +0000
Message-ID: <413202.c2930443767@nixpkgs.nixlore.dev>
In-Reply-To: <413202@nixpkgs.nixlore.dev>
References: <413202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413202#issuecomment-2930443767
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Admittedly I had considered the security implications of this, ie, trusting microcode updates from a GitHub repo. I was unsure so I thought it would be better to have a PR up for discussion as a starting point.

> Duplicate of #336331

Wish I had seen it before :)

> From @ElvishJerricco's reply on Discourse
> It’s based on this repo, which appears to be a crowdsourced collection of microcodes. This isn’t exactly something I would be encouraging typical users to use

I agree. 

However I would argue that just having this package merged doesn't let any one deliberately use it. Unlike https://github.com/NixOS/nixpkgs/pull/336331, which packs it properly into a `microcode/AuthenticAMD.bin`.
