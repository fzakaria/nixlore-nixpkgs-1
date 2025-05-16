From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd.network.netdevs.<name>.wireguardPeers: `PublicKeyFile` not working
Date: Fri, 16 May 2025 22:00:03 +0000
Message-ID: <407735.c2887745824@nixpkgs.nixlore.dev>
In-Reply-To: <407735@nixpkgs.nixlore.dev>
References: <407735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407735#issuecomment-2887745824
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't really matter what system provisions your NixOS 24.11 system. If the provisioned system isn't using `systemd` `257`, you cannot use options introduced in `257`.
