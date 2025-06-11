From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copy-tarballs: drop perl bindings
Date: Wed, 11 Jun 2025 23:52:32 +0000
Message-ID: <361700.c2964566919@nixpkgs.nixlore.dev>
In-Reply-To: <361700@nixpkgs.nixlore.dev>
References: <361700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361700#issuecomment-2964566919
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected and fixed in https://github.com/NixOS/nixpkgs/pull/414869.

Now I applied this patch for nixos/infra to pluto.nixos.org and mirror-tarballs.service works again.
