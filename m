From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.7.2 -> 1.8.0
Date: Wed, 21 May 2025 06:45:17 +0000
Message-ID: <402752.c2896787461@nixpkgs.nixlore.dev>
In-Reply-To: <402752@nixpkgs.nixlore.dev>
References: <402752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402752#issuecomment-2896787461
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect on evaluation says that this merge broke x86_64-darwin stdenv via:
https://hydra.nixos.org/build/298042835/nixlog/140/tail
