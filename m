From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: use runCommand instead of phases
Date: Sun, 17 Mar 2024 16:36:35 +0000
Message-ID: <296645.c2002532782@nixpkgs.nixlore.dev>
In-Reply-To: <296645@nixpkgs.nixlore.dev>
References: <296645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296645#issuecomment-2002532782
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stdenv.runCommand is better because it doesn't exist.
