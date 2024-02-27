From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: log build hooks as they run
Date: Tue, 27 Feb 2024 01:09:52 +0000
Message-ID: <290081.r1902327589@nixpkgs.nixlore.dev>
In-Reply-To: <290081@nixpkgs.nixlore.dev>
References: <290081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290081#pullrequestreview-1902327589
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like how this makes the Nix build process more discoverable. I've learned a lot about Nix from reading logs, and this turbo-charges that process.

I've got a couple questions about the most complicated piece of this review, the `"${NIX_DEBUG:-0}" < 2` section. Dropping that complexity would be ideal, in my view, if it didn't come with bad tradeoffs.
