From: "pnmadelaine" <pnmadelaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fstar: build with dune
Date: Fri, 22 Dec 2023 13:07:32 +0000
Message-ID: <275924.c1867667460@nixpkgs.nixlore.dev>
In-Reply-To: <275924@nixpkgs.nixlore.dev>
References: <275924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275924#issuecomment-1867667460
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@someplaceguy thanks for testing this!
I don't think adding `fstarDune` as a propagated build input is a good idea, since it would expose two F* binaries.
Instead I propagated `fstarDune.buildInputs` directly.
It does not feel too awkard to me, what do you think?
