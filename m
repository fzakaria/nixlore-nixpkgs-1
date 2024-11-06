From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.9.25 -> 2.0.1
Date: Wed, 06 Nov 2024 15:03:23 +0000
Message-ID: <351772.c2459996695@nixpkgs.nixlore.dev>
In-Reply-To: <351772@nixpkgs.nixlore.dev>
References: <351772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351772#issuecomment-2459996695
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pantheon has 2 packages to fix to get nixosTests.pantheon build:

- switchboard-plug-about: https://gitlab.archlinux.org/archlinux/packaging/packages/switchboard-plug-about/-/raw/d3716abb1a37b88a427a4227bdfb63dcf915f757/fwupd-2.0-compat.patch
- elementary-settings-daemon: https://gitlab.archlinux.org/archlinux/packaging/packages/pantheon-settings-daemon/-/raw/e1f48299fdc39d3825fa65cfbcce54678e34a823/fwupd-2.0-compat.patch

I forwarded both patches to upstream (assuming we can't land breaking changes during freeze I want to get some upstream feedback if possible)
