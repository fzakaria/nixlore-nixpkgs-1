From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-wide: Replace unsupported dontCheck with doCheck attribute
Date: Tue, 30 Apr 2024 20:31:23 +0000
Message-ID: <307838.c2087140414@nixpkgs.nixlore.dev>
In-Reply-To: <307838@nixpkgs.nixlore.dev>
References: <307838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307838#issuecomment-2087140414
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found another interesting tidbit in relation to `doPhase` and `dontPhase`, @AndersonTorres: [the `runPhase` shell function in `pkgs/stdenv/generic/setup.sh:1551`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L1551-L1559) provides a good overview of what is used and how.

I'd like to look into creating a "negating alias" for all the `do*` variables to allow for the possibility phase them out at some point in the (far) future. Any objections?
