From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: deprecate networking.extraHosts
Date: Wed, 04 Jun 2025 20:21:11 +0000
Message-ID: <413925.c2941352670@nixpkgs.nixlore.dev>
In-Reply-To: <413925@nixpkgs.nixlore.dev>
References: <413925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413925#issuecomment-2941352670
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know some anime-styled games alternative-launchers that expect to see some very specific commentaries in /etc/hosts before launching/patching. How are we going to inject those comments without this field that allows abstract values?

FIY: This was attempted before https://github.com/NixOS/nixpkgs/pull/27791

EDIT: This seems more like a problem of vocabulary, misleading to bad usage patterns. Instead, this option should be renamed to something that does not mention “hosts”, like `appendAbstractly`, and document it to “use it as a last resource for automation”.
