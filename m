From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovide (both nixpkgs-23.11 and nixpkgs-unstable) on x86_64-darwin
Date: Thu, 22 Feb 2024 22:24:54 +0000
Message-ID: <290611.c1960428895@nixpkgs.nixlore.dev>
In-Reply-To: <290611@nixpkgs.nixlore.dev>
References: <290611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290611#issuecomment-1960428895
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, `nix-build -A neovide` from nixpkgs master (a3047b383c75) and `nix-shell -p neovide` locally succeed just fine on NixOS 23.11 for me.
