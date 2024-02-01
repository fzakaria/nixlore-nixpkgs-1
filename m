From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: remove default systemd dependencies
Date: Thu, 01 Feb 2024 01:30:04 +0000
Message-ID: <284627.c1920309297@nixpkgs.nixlore.dev>
In-Reply-To: <284627@nixpkgs.nixlore.dev>
References: <284627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284627#issuecomment-1920309297
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we want to change the iptables firewall to also use the same dependencies in this PR? I don't see any reason that they should be different. Of course a bit more testing would be required.
