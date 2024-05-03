From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rke2: add rke2 service
Date: Fri, 03 May 2024 11:20:42 +0000
Message-ID: <308090.c2092806697@nixpkgs.nixlore.dev>
In-Reply-To: <308090@nixpkgs.nixlore.dev>
References: <308090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308090#issuecomment-2092806697
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest you add some tests. For inspiration again:
https://github.com/NixOS/nixpkgs/tree/master/nixos/tests/k3s

Also, keep commits squashed. A single commit per NixOS module (nixos/rke2: xxx), NixOS test (nixos/tests/rke2: xxx) is ideal. Unless you are doing something unusual. But as you are adding it new, it should be a single commit.

Also add the test to the rke2 package (rke2: xxx), such that for whatever change to package it gets triggered and tested.
