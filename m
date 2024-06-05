From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] Revert "python3Packages.xapp: 2.4.1 -> 21" and "python3Packages.xapp: 21 -> 22"
Date: Wed, 05 Jun 2024 16:06:02 +0000
Message-ID: <317489.c2150439050@nixpkgs.nixlore.dev>
In-Reply-To: <317489@nixpkgs.nixlore.dev>
References: <317489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317489#issuecomment-2150439050
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are basically [no changes](https://github.com/linuxmint/python3-xapp/compare/2.4.1...2.4.2) between 2.4.1 (target) and 2.4.2 (latest), so the backport is mostly to fix hashes.
