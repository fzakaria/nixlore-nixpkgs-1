From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix SSH in initrd
Date: Mon, 01 Jul 2024 12:59:40 +0000
Message-ID: <323796.c2200080557@nixpkgs.nixlore.dev>
In-Reply-To: <323796@nixpkgs.nixlore.dev>
References: <323796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323796#issuecomment-2200080557
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My own two PRs, fighting like this… (https://github.com/NixOS/nixpkgs/pull/82603, https://github.com/NixOS/nixpkgs/pull/323753)

Can’t you just `copy_bin_and_libs` the `sshd-session` thing too in `boot.initrd.extraUtilsCommands`?
