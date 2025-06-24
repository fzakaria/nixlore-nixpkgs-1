From: "panicrune" <panicrune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbox: don't force use of sudo in netbox-manage
Date: Tue, 24 Jun 2025 09:22:29 +0000
Message-ID: <419237.c2999521541@nixpkgs.nixlore.dev>
In-Reply-To: <419237@nixpkgs.nixlore.dev>
References: <419237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419237#issuecomment-2999521541
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i took the liberty to add a somewhat helpful phrase if executed as anyone but root or netbox
and made it skip the runuser invocation if the user is already netbox. i hope this is satisfactory
