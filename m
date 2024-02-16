From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildBazelPackage: fetchAttrs: ${name}-deps.tar.gz is platform-dependent
Date: Fri, 16 Feb 2024 16:19:46 +0000
Message-ID: <289016.c1948788814@nixpkgs.nixlore.dev>
In-Reply-To: <289016@nixpkgs.nixlore.dev>
References: <289016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289016#issuecomment-1948788814
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe there are scenarios like large external dependency repositories where a mechanism similar to hackage2nix could be built, somewhat automating the generation of the Nix packages to override with.

Mmm, this idea is tempting. It seems like it ought to be technically feasible...
