From: "ImYuugen" <ImYuugen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-24.05] ffado: fix hash
Date: Thu, 13 Jun 2024 12:58:59 +0000
Message-ID: <318364.c2165598581@nixpkgs.nixlore.dev>
In-Reply-To: <318364@nixpkgs.nixlore.dev>
References: <318364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318364#issuecomment-2165598581
X-GitHub-Login: ImYuugen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the package.
The expected hash is `sha256-0iFXYyGctOoHCdc232Ud80/wV81tiS7ItiS0uLKyq2Y=` (which was correct before your commit)
Please review your own commits before merging.
