From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hylafaxplus: fix with new `libtiff_4_5`
Date: Tue, 31 Oct 2023 22:07:01 +0000
Message-ID: <264226.c1788103107@nixpkgs.nixlore.dev>
In-Reply-To: <264226@nixpkgs.nixlore.dev>
References: <264226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264226#issuecomment-1788103107
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For each CVE link in https://github.com/NixOS/nixpkgs/pull/261791#issuecomment-1768177356 I did this...

Awesome thanks, I had missed this. I should have noticed that the CVEs are actually named in the issues themselves, I could have searched for them.


`knownVulnerabilities` is indeed a rather blunt tool, but we don't have any other mechanism. It also stops `nixpkgs-review` from testing a package which can lead to further bitrot.

Arguably we're not proposing adding `knownVulnerabilities` to a patched libtiff 4.5 in the stable branch, which is exactly the same piece of software, so why would we add it here? I think I'm worried about the possibility of this remaining in this state long-term.
