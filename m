From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: rime-japanese
Date: Thu, 14 Mar 2024 10:21:56 +0000
Message-ID: <295527.c1997110356@nixpkgs.nixlore.dev>
In-Reply-To: <295527@nixpkgs.nixlore.dev>
References: <295527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295527#issuecomment-1997110356
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this won't be trivial — [generateFetchSchema.sh](https://github.com/NixOS/nixpkgs/blob/55235c850195518933ff69ac3e46efb2b51d160f/pkgs/data/misc/rime-data/generateFetchSchema.sh) under rime-data is designed to only work for schemas under the rime organization, and needs to be rewritten to support repos under other owners... I'll see what we can do
