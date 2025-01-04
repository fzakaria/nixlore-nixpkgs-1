From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild with --use-remote-sudo flag and allowed users for nix daemon set to root doesn't work
Date: Sat, 04 Jan 2025 22:02:55 +0000
Message-ID: <370607.c2571422974@nixpkgs.nixlore.dev>
In-Reply-To: <370607@nixpkgs.nixlore.dev>
References: <370607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370607#issuecomment-2571422974
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like intended behaviour? If you were expecting it to build in the remote host, you need the `--build-host` flag.
