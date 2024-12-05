From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: 0.12.16 -> 0.14.4
Date: Thu, 05 Dec 2024 13:02:35 +0000
Message-ID: <355366.c2520268061@nixpkgs.nixlore.dev>
In-Reply-To: <355366@nixpkgs.nixlore.dev>
References: <355366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355366#issuecomment-2520268061
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO the updater can stay for now. Maybe we can ask upstream to add a simple way to disable it.

---

> I have a follow-up question - how did you get/generate the Flake URL (github:nixos/nixpkgs/6b2bd7588dfb58281f66c8837e5e5ed92d04862f) from the PR? I'd love to learn how to do this myself for future PRs 🙏

@phsb5321 It boils down to `github:NixOS/nixpkgs/<last commit of this PR>`. So just head to the "Commits" tab and copy the full sha1 hash of the last commit (in this case `6b2bd7588dfb58281f66c8837e5e5ed92d04862f`)
