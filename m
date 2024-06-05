From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] xtensor & xsimd updates
Date: Wed, 05 Jun 2024 07:00:26 +0000
Message-ID: <313306.c2149028331@nixpkgs.nixlore.dev>
In-Reply-To: <313306@nixpkgs.nixlore.dev>
References: <313306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313306#issuecomment-2149028331
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xsimd now fails on *-darwin:
https://hydra.nixos.org/build/262200221/nixlog/1/tail
https://hydra.nixos.org/build/262148581/nixlog/1/tail

/cc the staging-next PR https://github.com/NixOS/nixpkgs/pull/316075
nix-review-tools report hundreds of builds blocked by that
