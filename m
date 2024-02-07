From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Wed, 07 Feb 2024 13:37:51 +0000
Message-ID: <284135.c1932070042@nixpkgs.nixlore.dev>
In-Reply-To: <284135@nixpkgs.nixlore.dev>
References: <284135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284135#issuecomment-1932070042
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think sort-keys should be user-definable, the sorting of specialisations is one instance where people might have different preferences for how they are sorted, depending on what the specialisations are used for, but also because people might have other, non-nixos bootloader entries that they want to sort relatively to the nixos ones. So I think it makes sense to offer people this flexibility.

Ideally, boot counting would be completely orthogonal to this and would not need to rely on sort-keys.
