From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/renovate: Fix ShellCheck issue
Date: Sun, 12 Jan 2025 13:35:27 +0000
Message-ID: <373131.rc1912453209@nixpkgs.nixlore.dev>
In-Reply-To: <373131.r2545435083@nixpkgs.nixlore.dev>
References: <373131@nixpkgs.nixlore.dev> <373131.r2545435083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373131#discussion_r1912453209
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix

Please leave these changes out of this PR. The ShellCheck fixes are already handled in https://github.com/NixOS/nixpkgs/pull/349573

Reformat will probably be done by a treewide PR at some point.
