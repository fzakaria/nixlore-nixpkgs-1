From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pulumiPackages: update
Date: Sat, 30 Aug 2025 12:11:41 +0000
Message-ID: <394166.c3239224542@nixpkgs.nixlore.dev>
In-Reply-To: <394166@nixpkgs.nixlore.dev>
References: <394166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394166#issuecomment-3239224542
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto, can you take a look at this please?

Note that this PR removes internal `mkPulumiPackage` function that is not flexible enough for newer plugin versions (see https://github.com/NixOS/nixpkgs/pull/394166#issuecomment-2799859079). That is, consider updated packages to be written from scratch.
