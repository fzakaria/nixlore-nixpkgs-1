From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden-cli and swagger-cli (nodejs: noBrokenSymlinks)
Date: Sat, 15 Feb 2025 11:17:36 +0000
Message-ID: <380227.c2660876044@nixpkgs.nixlore.dev>
In-Reply-To: <380227@nixpkgs.nixlore.dev>
References: <380227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380227#issuecomment-2660876044
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sweet-folders GTK theme suffers from this. [@D3vil0p3r](https://github.com/D3vil0p3r) fixed with a `dontCheckForBrokenSymlinks = true` override

Here the fix for Sweet Folder. It has been fixed upstream so I created the PR for the latest commit, please review: https://github.com/NixOS/nixpkgs/pull/382287
