From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turso-cli: 0.87.2 -> 0.87.4
Date: Sat, 18 Nov 2023 17:01:24 +0000
Message-ID: <267927.c1817570497@nixpkgs.nixlore.dev>
In-Reply-To: <267927@nixpkgs.nixlore.dev>
References: <267927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267927#issuecomment-1817570497
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Respectfully,  this PR  prior to being abandoned didn't just update a version and sha. It touched multiple files and had a diff of 5000+ lines of code. 

The contribution guidelines that are followed are in place to stop mistakes like this from being made unconsciously and also serve to allow automated tools like our faithful Ofborg to perform the correct tests to attempt to ensure stability in nixpkgs.

I'd encourage you to reattempt this, perhaps investigate using `nix-update` to perform this change from a clean branch off of master or to reset this branch to the head of master and to run `nix-update turso-cli`.
