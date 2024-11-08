From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-rs: 0.7.0 -> 0.7.1
Date: Fri, 08 Nov 2024 20:28:27 +0000
Message-ID: <354419.c2465698094@nixpkgs.nixlore.dev>
In-Reply-To: <354419@nixpkgs.nixlore.dev>
References: <354419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354419#issuecomment-2465698094
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Unrelated: Can't we use `Cargo.lock` from upstream?
> I don't know nix well and ofborg-eval went wrong. Can we really lockFile = "${src}/Cargo.lock";?

Sorry, was just wondering (and not thinking). That's "import from derivation" which isn't allowed in nixpkgs but works locally :man_shrugging:
