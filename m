From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rust-analyzer-unwrapped: 2024-09-02 -> 2024-11-11
Date: Sun, 10 Nov 2024 14:45:46 +0000
Message-ID: <354304.c2466763155@nixpkgs.nixlore.dev>
In-Reply-To: <354304@nixpkgs.nixlore.dev>
References: <354304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354304#issuecomment-2466763155
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The r-a binary works for my nvim/coc.nvim setup, and I couldn't reproduce the failure by running the test script with `nix develop --ignore-environment` env. I guess it might be some other env issue which prevents r-a from finding the std src.

Could we disable that test for now?
