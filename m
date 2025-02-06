From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Thu, 06 Feb 2025 07:53:26 +0000
Message-ID: <363992.c2639081678@nixpkgs.nixlore.dev>
In-Reply-To: <363992@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#issuecomment-2639081678
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I have been ignoring it for the past weeks, I've been working insanely hard at startups and haven't gotten the change to switch to `buildMozillaMach`. I will prioritise getting started to use `buildMozillaMach` as [recommended by emilazy in this comment](https://github.com/NixOS/nixpkgs/pull/363992#pullrequestreview-2523997020) and I will not let this merge until upstream is stable as it is still in beta because it's a single developer that can't make promises like security on their website from before which caused 12 days of unreported vulnerabilities in the nix ecosystem and rolled back without notifying that it involves several CVE's ranging from high to low, [for context read here](https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2508814428) as well as [here](https://github.com/NixOS/nixpkgs/pull/363992#pullrequestreview-2523997020), this pr is simply going to be blocked from being merged until it's stable, switched to `buildMozillaMach` and llvm closure size issue is figured out.


No hate to you @mauro-balades but it's just that nixpkgs has a very big security policy from @mweinelt (Maintainer of Firefox package in nixpkgs) to follow according, the fact you did leave it for **12 days** when nixpkgs wasn't notified this reintroduces security vulnerabilities to mark it accordingly with `meta.knownVulnerabilities` so our users are aware, which caused this to be blocked till stable. There is also other factors to take into account but that was the main factor.
