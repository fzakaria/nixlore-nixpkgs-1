From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Add functions.escapeSystemdExecArg[s]
Date: Sun, 27 Apr 2025 12:42:11 +0000
Message-ID: <401680.rc2062618602@nixpkgs.nixlore.dev>
In-Reply-To: <401680.rc2059941930@nixpkgs.nixlore.dev>
References: <401680@nixpkgs.nixlore.dev> <401680.rc2059941930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401680#discussion_r2062618602
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/functions/default.nix b/pkgs/os-specific/linux/systemd/functions/default.nix

Ok, I've [done](https://github.com/NixOS/nixpkgs/compare/master...roberth:nixpkgs:systemd-functions-bad) it, but as a `lib` maintainer I wouldn't accept it. Now the `lib` testing depends on NixOS? Not cool. Also it presents a slippery slope as to what the scope of `lib` even is. Didn't feel right. Wasted my time.
