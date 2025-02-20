From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghostty: add wrapper with configuration
Date: Thu, 20 Feb 2025 13:24:34 +0000
Message-ID: <383645.r2629835151@nixpkgs.nixlore.dev>
In-Reply-To: <383645@nixpkgs.nixlore.dev>
References: <383645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383645#pullrequestreview-2629835151
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't personally understand the justification and premise behind this PR. Why not just generate a config file (which is just key-value pairs with listsAsDuplicateKeys turned on)? Is there any other terminal emulator that does this?
