From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: ERROR: Not a Btrfs subvolume. Does not create LUKS configuration
Date: Fri, 13 Sep 2024 04:57:22 +0000
Message-ID: <341481.c2348029503@nixpkgs.nixlore.dev>
In-Reply-To: <341481@nixpkgs.nixlore.dev>
References: <341481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341481#issuecomment-2348029503
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd that your `lsblk` output isn't showing `vg1-lv1` on `/nix`.

I think the issue is with the bind mount on `/etc/nixos`. I thing it's getting confused about that, but that's just a hunch.
