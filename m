From: "Logan-A" <Logan-A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: 2.2.13 -> 2.2.15
Date: Sat, 01 Feb 2025 03:20:47 +0000
Message-ID: <378330.c2628737077@nixpkgs.nixlore.dev>
In-Reply-To: <378330@nixpkgs.nixlore.dev>
References: <378330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378330#issuecomment-2628737077
X-GitHub-Login: Logan-A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay Alam and I were able to reproduce this issue on our own Debian system by removing all our IPv6 addresses and routes and found that the merage request I linked doesn't fix this.

We're going to work on a small patch to fix this bug.
