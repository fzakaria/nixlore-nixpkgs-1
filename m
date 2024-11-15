From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration: Rust cleanups
Date: Fri, 15 Nov 2024 21:25:17 +0000
Message-ID: <356281.c2479953648@nixpkgs.nixlore.dev>
In-Reply-To: <356281@nixpkgs.nixlore.dev>
References: <356281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356281#issuecomment-2479953648
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While nix build was using 33Gigs of memory, the test still completed sucessfully for me when checked out on the pr. my peak memory usage was below 40 Gigs
