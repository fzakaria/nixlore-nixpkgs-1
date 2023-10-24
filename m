From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: 0.1.4 -> 0.1.5
Date: Tue, 24 Oct 2023 19:26:52 +0000
Message-ID: <262500.c1777889505@nixpkgs.nixlore.dev>
In-Reply-To: <262500@nixpkgs.nixlore.dev>
References: <262500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262500#issuecomment-1777889505
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one great way to avoid the wait is to checkout the nixos-unstable branch and cherry-pick whatever PR you are interested . Then you `nixos-rebuild -f ~/nixpkgs`
