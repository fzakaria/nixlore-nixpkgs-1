From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Thu, 12 Jun 2025 11:55:29 +0000
Message-ID: <413097.c2966397641@nixpkgs.nixlore.dev>
In-Reply-To: <413097@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#issuecomment-2966397641
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having this be call-able as a standalone script for maintainers is a nice-to-have but ultimately not my primary goal nor a requirement. I want this in CI. 

I opted however to take the path of making a PR which gets us half-way there and leave for it to someone else to continue integrating it fully with the CI, maybe over new-years once I've switched from academia to industry will I involve myself more with CI in general. 

Please feel free to take over the PR as you see fit, be it merging it and continue working on it or cherry-picking the commit and reworking the approach as you see fit before up-streaming it. :)
