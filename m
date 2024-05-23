From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [Backport release-23.11] tailscale: 1.58.2 -> 1.66.4
Date: Thu, 23 May 2024 12:24:12 +0000
Message-ID: <313691.c2126977656@nixpkgs.nixlore.dev>
In-Reply-To: <313691@nixpkgs.nixlore.dev>
References: <313691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313691#issuecomment-2126977656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also need to backport https://github.com/NixOS/nixpkgs/pull/311176 to fix tailscale ssh or just don't backport the combined binary commit.

Also please review and merge the linked PR.
