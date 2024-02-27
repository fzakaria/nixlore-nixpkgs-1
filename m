From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Tue, 27 Feb 2024 19:26:06 +0000
Message-ID: <291897.r1904632454@nixpkgs.nixlore.dev>
In-Reply-To: <291897@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#pullrequestreview-1904632454
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. As this is based on the flashrom package it's already likely to work, since flashprog is a fork of that. I've also tested the build of the package locally and it produces a working executable on current nixos-unstable on x86_64-linux :)

Reviewed-by: hcsch <hcsch@users.noreply.github.com>
