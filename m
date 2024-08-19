From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab test reliably hangs with erofs-utils 1.8.1
Date: Mon, 19 Aug 2024 14:08:32 +0000
Message-ID: <335611.c2296672833@nixpkgs.nixlore.dev>
In-Reply-To: <335611@nixpkgs.nixlore.dev>
References: <335611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335611#issuecomment-2296672833
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It almost certainly comes from this invocation of `mkfs.erofs`:

https://github.com/NixOS/nixpkgs/blob/097350409e37e6fd7d6f93610107fa15f6d82911/nixos/modules/virtualisation/qemu-vm.nix#L140C9-L153C1

I'll hopefully have time to look at this in more detail soon.
