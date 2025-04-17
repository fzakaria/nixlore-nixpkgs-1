From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-automounts: might cause orphaned mount units -> inhibiting switch generations
Date: Thu, 17 Apr 2025 22:14:02 +0000
Message-ID: <398523.c2814118087@nixpkgs.nixlore.dev>
In-Reply-To: <398523@nixpkgs.nixlore.dev>
References: <398523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398523#issuecomment-2814118087
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem on another host, but with btrfs now:
`restarting sysinit-reactivation.target
Error: Failed to open unit file /nix/store/5i71hms3sayvqq9jkx4xm3xpc5sis6ix-nixos-system-nax-desktop-24.11.20250412.26d499f/etc/systemd/system/disks-0ssd-snapraid.mount

Caused by:
    No such file or directory (os error 2)`
