From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aacgain: Use vendored version of `faad2`
Date: Sat, 16 Dec 2023 15:16:49 +0000
Message-ID: <274745.c1858841295@nixpkgs.nixlore.dev>
In-Reply-To: <274745@nixpkgs.nixlore.dev>
References: <274745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274745#issuecomment-1858841295
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@robbinch: Do you think the change is acceptable like this? Would it be preferrable to switch entirely to the vendored dependencies instead of using their more recent equivalents from the Nix store (i.e. should I remove `postPatch` entirely)?
