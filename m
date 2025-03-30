From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm.fetchDeps: doesn't work for cross compiling
Date: Sun, 30 Mar 2025 20:21:35 +0000
Message-ID: <394625.c2764729573@nixpkgs.nixlore.dev>
In-Reply-To: <394625@nixpkgs.nixlore.dev>
References: <394625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394625#issuecomment-2764729573
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not too familiar with cross compilation, but I'll try to look into this issue.

I tried `nix build github:NixOS/nixpkgs/nixos-unstable#pkgsCross.aarch64-multiplatform.readest`, but I'm getting long builds like nodejs and webkitgtk, am I doing something wrong?
