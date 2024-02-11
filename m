From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libewf-legacy: migrate to by-name
Date: Sun, 11 Feb 2024 10:03:49 +0000
Message-ID: <287912.c1937504188@nixpkgs.nixlore.dev>
In-Reply-To: <287912@nixpkgs.nixlore.dev>
References: <287912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287912#issuecomment-1937504188
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, but how were the previous commits merged?

The previous commits were merged by using the old path (pkgs/development/libraries) but forgot to add libewf-legacy in `all-packages.nix`. Indeed the commit related to the master branch was merged, the one related to the backport no.

Is it possible to create a backport to 23.11 for this current one?
