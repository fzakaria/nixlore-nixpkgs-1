From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pkgs/top-level/config.nix: add selinux support
Date: Sun, 06 Apr 2025 16:00:05 +0000
Message-ID: <396168.c2781489597@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168#issuecomment-2781489597
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's fair though the plan may be changing and labels won't be applied to the store but to the current system

What does that mean? You mean you want to apply labels to the inodes of the symlinks in /run/current-system?

That doesn't give you any security though. Things can just reach to the nix store directly to bypass things (many things just point to nix store directly after all to load things)
