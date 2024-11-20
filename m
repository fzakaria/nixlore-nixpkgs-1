From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bat: init bat module
Date: Wed, 20 Nov 2024 02:28:11 +0000
Message-ID: <350079.c2487198217@nixpkgs.nixlore.dev>
In-Reply-To: <350079@nixpkgs.nixlore.dev>
References: <350079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350079#issuecomment-2487198217
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went with `pkgs.formats.keyValue` and `mapAttrs'` instead. The home-manager setup is stupidly complex and pretty unnecessary, considering almost all options that don't have a value are aliases of options that do.
