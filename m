From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{exchange-calendars,pyluach}: init
Date: Tue, 29 Apr 2025 22:41:43 +0000
Message-ID: <387403.r2805221945@nixpkgs.nixlore.dev>
In-Reply-To: <387403@nixpkgs.nixlore.dev>
References: <387403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387403#pullrequestreview-2805221945
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks good now, though there are still some minor tweaks you could add:
* remove `with lib;` for e.g. better LSP output (see #208242)
* Add [`meta.changelog`](https://nixos.org/manual/nixpkgs/unstable/#var-meta-changelog) using something like `https://github.com/owner/repo/releases/tag/${src.tag}`
* Change the PR title to better describe what you are doing, "Exchange cal" is quite unclear (see CONTRIBUTING.md)

None of those are particularly important or blocking in my opinion, but are nice to have anyways.
