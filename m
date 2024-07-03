From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: fix Darwin builds
Date: Wed, 03 Jul 2024 02:07:54 +0000
Message-ID: <324137.r2155197553@nixpkgs.nixlore.dev>
In-Reply-To: <324137@nixpkgs.nixlore.dev>
References: <324137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324137#pullrequestreview-2155197553
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. tested with `nix-build  -E 'with import ./.{}; mealie.override { stdenv = clangStdenv; }'` on x64 linux

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
