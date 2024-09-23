From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firewall.service failure on upgrade
Date: Mon, 23 Sep 2024 12:39:37 +0000
Message-ID: <343533.c2368099295@nixpkgs.nixlore.dev>
In-Reply-To: <343533@nixpkgs.nixlore.dev>
References: <343533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343533#issuecomment-2368099295
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My config is very simple, so I'm not sure what I could change to try to track this down. Even with just `networking.firewall.enable` set to true, and no other firewall config, I get the error. And I don't have any kernel-related configuration.

It looks like this block should be enabled by default thought, if I understand the line I linked to earlier, and this one correctly: https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/generic.nix#L105

Obviously most people aren't experiencing this issue though, so I'm confused about what's happening.
