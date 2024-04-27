From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jrnl
Date: Sat, 27 Apr 2024 05:39:09 +0000
Message-ID: <306399.c2080373762@nixpkgs.nixlore.dev>
In-Reply-To: <306399@nixpkgs.nixlore.dev>
References: <306399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306399#issuecomment-2080373762
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curious, upstream reported something similar on https://github.com/jrnl-org/jrnl/pull/1878 and a quick grep really show similar outputs on https://github.com/jrnl-org/jrnl/actions/runs/8467752655/job/23199200513.

But, our pytest-bdd is on 7.1.2 (https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pytest-bdd/default.nix#L17) a bit strange.
