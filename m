From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: fix cross compilation
Date: Fri, 23 Feb 2024 22:52:59 +0000
Message-ID: <290761.c1962103530@nixpkgs.nixlore.dev>
In-Reply-To: <290761@nixpkgs.nixlore.dev>
References: <290761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290761#issuecomment-1962103530
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also noticed failures downstream in my workflows, see e.g. [this GH actions run](https://github.com/nix-ocaml/nix-overlays/actions/runs/8018602229/job/21904817165).

I tested the rev from this PR in my repo and it fixed the issue too, but I haven't attempted to reproduce the issue reported in https://github.com/NixOS/nixpkgs/pull/290761#issuecomment-1960806515.
