From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.*.ghcWithPackages: Fix on darwin
Date: Mon, 09 Jun 2025 22:39:37 +0000
Message-ID: <415434.c2957198213@nixpkgs.nixlore.dev>
In-Reply-To: <415434@nixpkgs.nixlore.dev>
References: <415434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415434#issuecomment-2957198213
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What makes you say that?

These derivations used to build. I'm not sure what changed but presumably this code wouldn't have ever worked if those placeholders were in the paths.
