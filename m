From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aquamarine: fix build
Date: Fri, 23 Aug 2024 06:12:33 +0000
Message-ID: <335788.c2306364012@nixpkgs.nixlore.dev>
In-Reply-To: <335788@nixpkgs.nixlore.dev>
References: <335788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335788#issuecomment-2306364012
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like upstream patch already trickled down into release and `nixpkgs` causing patch conflict in `staging`. Proposed a simple fix as:
- https://github.com/NixOS/nixpkgs/pull/336699
