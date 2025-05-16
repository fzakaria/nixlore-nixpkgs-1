From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd.network.netdevs.<name>.wireguardPeers: `PublicKeyFile` not working
Date: Fri, 16 May 2025 21:55:43 +0000
Message-ID: <407735.c2887741045@nixpkgs.nixlore.dev>
In-Reply-To: <407735@nixpkgs.nixlore.dev>
References: <407735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407735#issuecomment-2887741045
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. I don't know what the issue here is. `PublicKeyFile` was introduced in `systemd` `257`. If you're using `256`, you cannot use `PublicKeyFile`.
