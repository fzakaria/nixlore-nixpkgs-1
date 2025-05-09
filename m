From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: add backdoor based on systemd-ssh-proxy & AF_VSOCK
Date: Fri, 09 May 2025 11:03:22 +0000
Message-ID: <392030.c2866129730@nixpkgs.nixlore.dev>
In-Reply-To: <392030@nixpkgs.nixlore.dev>
References: <392030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392030#issuecomment-2866129730
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to set sshBackdoor.enable to true when using driverInteractive? I think that could be nice.

That's exactly the point of this, i.e. easier ssh for interactive debugging.

There's also https://github.com/NixOS/nixpkgs/pull/392117 which allows the same in the sandbox (and pdb), but I expect this to be a little more controversial.
