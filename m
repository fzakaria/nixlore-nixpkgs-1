From: "LDprg" <LDprg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable irqbalance per default
Date: Wed, 27 Mar 2024 12:42:15 +0000
Message-ID: <299477.c2022673446@nixpkgs.nixlore.dev>
In-Reply-To: <299477@nixpkgs.nixlore.dev>
References: <299477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299477#issuecomment-2022673446
X-GitHub-Login: LDprg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only case where you shouldn't use irq balance is on single core system (don't know if thats important for nixos) or you pin apps to specific cpu cores. Both is very rare with nixos and you could still disable those option if wished.
