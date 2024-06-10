From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] python311Packages.aubio: fix darwin build
Date: Mon, 10 Jun 2024 15:39:04 +0000
Message-ID: <317913.c2158689668@nixpkgs.nixlore.dev>
In-Reply-To: <317913@nixpkgs.nixlore.dev>
References: <317913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317913#issuecomment-2158689668
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 317913` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- ledfx
- ledfx.dist

  4 packages built:

- python311Packages.aubio
- python311Packages.aubio.dist
- python312Packages.aubio
- python312Packages.aubio.dist
