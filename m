From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 202301 -> 202401
Date: Sat, 03 Feb 2024 19:01:24 +0000
Message-ID: <284710.c1925429972@nixpkgs.nixlore.dev>
In-Reply-To: <284710@nixpkgs.nixlore.dev>
References: <284710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284710#issuecomment-1925429972
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I believe this PR caused this regression on `*-darwin`:
https://hydra.nixos.org/build/248411515/nixlog/1/tail

Currently in PR #285983
