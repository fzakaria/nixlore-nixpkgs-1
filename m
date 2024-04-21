From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.kmonad: mark as broken on darwin
Date: Sun, 21 Apr 2024 20:21:02 +0000
Message-ID: <305823.c2068187133@nixpkgs.nixlore.dev>
In-Reply-To: <305823@nixpkgs.nixlore.dev>
References: <305823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305823#issuecomment-2068187133
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin specific overrides should go to `configuration-darwin.nix` which is unconditionally applied there.
