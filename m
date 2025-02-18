From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdformat: 0.7.18 -> 0.7.19
Date: Tue, 18 Feb 2025 11:04:45 +0000
Message-ID: <360409.c2665310985@nixpkgs.nixlore.dev>
In-Reply-To: <360409@nixpkgs.nixlore.dev>
References: <360409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360409#issuecomment-2665310985
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR actually only updates the version number but not the source hash, and so we're still building the old version, just with 1.7.19 added as the label for nix.

https://github.com/NixOS/nixpkgs/pull/383077
