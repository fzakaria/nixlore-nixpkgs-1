From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.coqeal: 2.0.3 -> 2.1.0
Date: Tue, 18 Feb 2025 19:46:26 +0000
Message-ID: <383144.c2666784668@nixpkgs.nixlore.dev>
In-Reply-To: <383144@nixpkgs.nixlore.dev>
References: <383144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383144#issuecomment-2666784668
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl CI green both here and on https://github.com/coq-community/coq-nix-toolbox/pull/327
I took the opportunity to fix the overidability of coq-elpi (CI was green and I only discovered the issue when doing an overlay in the CI of mathcomp)
