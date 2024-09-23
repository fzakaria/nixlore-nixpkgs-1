From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add script to automatically update nix-fallback-paths
Date: Mon, 23 Sep 2024 16:46:38 +0000
Message-ID: <343657.c2368826516@nixpkgs.nixlore.dev>
In-Reply-To: <343657@nixpkgs.nixlore.dev>
References: <343657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343657#issuecomment-2368826516
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I do agree with Eelco about having one release process, I think we can still use https://github.com/NixOS/nix/pull/11565 to make the process easier to understand, and easier to check, and easier to use or abuse in a pinch. It just needs to replace some perl code by a simpler download.
