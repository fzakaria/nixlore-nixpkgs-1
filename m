From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: fix version script with lld 17+
Date: Sun, 16 Jun 2024 07:48:27 +0000
Message-ID: <320199.r2121153645@nixpkgs.nixlore.dev>
In-Reply-To: <320199@nixpkgs.nixlore.dev>
References: <320199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320199#pullrequestreview-2121153645
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.
`nix-build -A pkgsLLVM.libgcrypt` builds and no rebuilds with `nix-build -A libgcrypt`

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
