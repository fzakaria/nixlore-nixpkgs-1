From: "ckeller" <ckeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.smtcoq: don't build currently-broken specific veriT
Date: Wed, 08 Jan 2025 08:58:37 +0000
Message-ID: <369217.c2577131968@nixpkgs.nixlore.dev>
In-Reply-To: <369217@nixpkgs.nixlore.dev>
References: <369217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369217#issuecomment-2577131968
X-GitHub-Login: ckeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix!
@vbgl SMTCoq can be useful without veriT, as veriT is only one possible backend.
In the long term, @arjunvish is working on a port to the last version of veriT.
In the middle term, I plan to maintain the version that is currently supported by SMTCoq. Adding making it compile for Coq Nix to my TODO list.
