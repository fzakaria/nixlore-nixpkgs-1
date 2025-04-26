From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: add backdoor based on systemd-ssh-proxy & AF_VSOCK
Date: Sat, 26 Apr 2025 20:43:31 +0000
Message-ID: <392030.c2832605207@nixpkgs.nixlore.dev>
In-Reply-To: <392030@nixpkgs.nixlore.dev>
References: <392030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392030#issuecomment-2832605207
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 when activated, it would be great if users don't need to find out which VM to reach via which magic vsock number. can you add a print message please that is something like `vsock debug interface: Connect to VM <machine name> via "ssh --foo --bar ..."` (The driver could print that somewhere)?
