From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: Use --hash-unit-ids when supported
Date: Sat, 29 Mar 2025 11:39:00 +0000
Message-ID: <391889.c2763311845@nixpkgs.nixlore.dev>
In-Reply-To: <391889@nixpkgs.nixlore.dev>
References: <391889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391889#issuecomment-2763311845
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mpickering Then I'd actually lean towards making this unconditional and now adding an `hashUnitIds` input.
