From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mealie: 1.2.0 -> 1.7.0
Date: Wed, 12 Jun 2024 18:58:29 +0000
Message-ID: <314294.c2163708802@nixpkgs.nixlore.dev>
In-Reply-To: <314294@nixpkgs.nixlore.dev>
References: <314294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314294#issuecomment-2163708802
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arf, seems like _something_ changed in the handling of `POSTGRES_DB` with this update, and my ~~awful hack~~ [glorious work-around](https://github.com/ambroisie/nix-config/blob/7ea10f7823c3e8d5a66fb7bec6df4c2fd2c8055c/modules/nixos/services/mealie/default.nix#L37-L43) to use socket auth is now broken again.

I'll try to post a comment when I identify the issue, in case anybody else wants to use that setup...
