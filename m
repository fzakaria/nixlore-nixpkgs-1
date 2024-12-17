From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: framework-tool: /dev/cros_ec not found error for most commands
Date: Tue, 17 Dec 2024 00:26:59 +0000
Message-ID: <365709.c2547233649@nixpkgs.nixlore.dev>
In-Reply-To: <365709@nixpkgs.nixlore.dev>
References: <365709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365709#issuecomment-2547233649
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if there's any good way to note a package is only compatible with certain kernel versions

It would only be possible if it's installed via a nixos module.

> At the very least, maybe it would be sensible to wrap the executable with a script that checks the kernel version?

Or simpler: just leave this issue open until we default to the new LTS kernel (6.12).
