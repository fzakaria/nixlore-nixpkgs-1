From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: add more systemd service hardening; move state dir in 24.05
Date: Thu, 04 Apr 2024 22:09:20 +0000
Message-ID: <292485.c2038333449@nixpkgs.nixlore.dev>
In-Reply-To: <292485@nixpkgs.nixlore.dev>
References: <292485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292485#issuecomment-2038333449
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~rebasing onto master. `backup-vaultwarden`'s `ReadOnlyDirectories` had `mkIf` and `hasPrefix` from no where, adding `lib.` ?~~ seems to be me misunderstanding git again.

for now ill make what i can source `configEnv.DATA_FOLDER`, I'm going to drop the move to `vaultwarden` over `bitwarden_rs` in the path in this commit as that seems like it should be done separately. the 2nd commit does this dependent on state version but i have low confidence in the quality of my solution, explanation of potential issues with it would be appreciated.

there should also be a release note for this breaking change right?
