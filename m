From: "pnmadelaine" <pnmadelaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fstar: build with dune
Date: Fri, 22 Dec 2023 13:09:36 +0000
Message-ID: <275924.c1867669400@nixpkgs.nixlore.dev>
In-Reply-To: <275924@nixpkgs.nixlore.dev>
References: <275924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275924#issuecomment-1867669400
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed some things in `fstarDune.buildInputs` are not necessary to propagate.
I am just going to do the same split you did in your PR if that's okay!
