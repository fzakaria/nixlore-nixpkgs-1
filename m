From: "Saeverix" <Saeverix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add rememberLastChoice option.
Date: Sat, 15 Feb 2025 22:51:04 +0000
Message-ID: <286672.c2661136408@nixpkgs.nixlore.dev>
In-Reply-To: <286672@nixpkgs.nixlore.dev>
References: <286672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286672#issuecomment-2661136408
X-GitHub-Login: Saeverix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@micha4w that looks like a great addition to this PR, but then automated when you enable the new `rememberLastChoice ` option.
Primary use for me is that I want to bootloader to stay on Windows after reboot. Especially useful when Windows is installing updates. And your solution also seems to work just fine when building a new NixOS generation.
