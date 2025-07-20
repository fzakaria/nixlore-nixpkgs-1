From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: renovate: cannot install using "nix profile install"
Date: Sun, 20 Jul 2025 10:54:39 +0000
Message-ID: <425474.c3094439453@nixpkgs.nixlore.dev>
In-Reply-To: <425474@nixpkgs.nixlore.dev>
References: <425474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425474#issuecomment-3094439453
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by https://github.com/NixOS/nixpkgs/pull/414448, fix should be https://github.com/NixOS/nixpkgs/pull/423137, tracking for the staging-next PR: https://nixpk.gs/pr-tracker.html?pr=425387

I also bisected this (and other PNPM packages) in https://github.com/NixOS/nixpkgs/issues/426636
