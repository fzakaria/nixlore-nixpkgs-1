From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projecteur: 0.9.2 -> 0.10
Date: Tue, 17 Oct 2023 16:11:37 +0000
Message-ID: <261643.c1766737307@nixpkgs.nixlore.dev>
In-Reply-To: <261643@nixpkgs.nixlore.dev>
References: <261643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261643#issuecomment-1766737307
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks good but nixpkgs-review fails, it might be due to me using `nix-path = nixpkgs=flake:nixpkgs` (I did not do a review since changing the nixpath to use the flake). Does it build for you?
