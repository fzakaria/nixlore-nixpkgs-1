From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: nextcloud-occ no longer works with envvars
Date: Fri, 20 Jun 2025 08:55:16 +0000
Message-ID: <412675.c2990336469@nixpkgs.nixlore.dev>
In-Reply-To: <412675@nixpkgs.nixlore.dev>
References: <412675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412675#issuecomment-2990336469
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into this problem as well now, as I need to write a NixOS test that invokes `nextcloud-occ user:add --password-from-env`. There is no other way to do this right now.
I would be in favor of applying the changes from @networkException https://github.com/NixOS/nixpkgs/issues/412675#issuecomment-2954198705 as a workaround for now and then we can find a better solution for the future.
