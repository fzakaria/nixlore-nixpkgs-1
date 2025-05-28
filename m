From: "Kabbone" <Kabbone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mautrix-whatsapp: broken config generation
Date: Wed, 28 May 2025 12:12:11 +0000
Message-ID: <407670.c2916074439@nixpkgs.nixlore.dev>
In-Reply-To: <407670@nixpkgs.nixlore.dev>
References: <407670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407670#issuecomment-2916074439
X-GitHub-Login: Kabbone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I just copied over the signal module and modified it for whatsapp. Perhaps I try to upstream it after my holiday in a couple of weeks if nothing happened already
You could just copy it over your config for now, seems to work fine: [fixed_mautrix-whatsapp](https://git.kabtop.de/Kabbone/nixos-config/raw/branch/main/modules/kabbone/mautrix-whatsapp.nix)
