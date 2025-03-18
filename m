From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treefmt: add configuration wrappers
Date: Tue, 18 Mar 2025 07:18:09 +0000
Message-ID: <390147.r2693242789@nixpkgs.nixlore.dev>
In-Reply-To: <390147@nixpkgs.nixlore.dev>
References: <390147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390147#pullrequestreview-2693242789
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that looks like a great addition to treefmt.

We can't have nixpkgs depend on treefmt-nix so it makes sense to have a liteweight version in nixpkgs directly.
