From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd: support systemd-creds in WireGuard
Date: Mon, 07 Oct 2024 03:33:35 +0000
Message-ID: <346964.c2395825643@nixpkgs.nixlore.dev>
In-Reply-To: <346964@nixpkgs.nixlore.dev>
References: <346964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346964#issuecomment-2395825643
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes! I've tweaked the existing test so one of the nodes gets the private key from systemd credentials.
