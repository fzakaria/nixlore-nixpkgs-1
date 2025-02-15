From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmReview: 2.12.0 -> 2.13.1
Date: Sat, 15 Feb 2025 11:50:45 +0000
Message-ID: <382294.c2660886967@nixpkgs.nixlore.dev>
In-Reply-To: <382294@nixpkgs.nixlore.dev>
References: <382294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382294#issuecomment-2660886967
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I re-applied the changes I did in https://github.com/NixOS/nixpkgs/pull/351767/files over the latest master and with the latest release of elm-review, and the problem with [broken package-lock.json](https://github.com/NixOS/nixpkgs/pull/351767#issuecomment-2445077875) file seems to have been resolved upstream.

The package now successfully builds on my nix-darwin and nixos machines.
