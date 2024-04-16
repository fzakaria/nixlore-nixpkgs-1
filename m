From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix.tests.compareEval
Date: Tue, 16 Apr 2024 11:45:43 +0000
Message-ID: <304332.r2003398382@nixpkgs.nixlore.dev>
In-Reply-To: <304332@nixpkgs.nixlore.dev>
References: <304332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304332#pullrequestreview-2003398382
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for the awesome code, shouldn't the evaluation machinery be generalized out of the test directory and be shared with the evaluation entrypoints for all of nixpkgs, cc @lilyinstarlight with whom we had discussions regarding reforming the evaluation entrypoints of nixpkgs.

Just to be sure, this idea of performing sharding has first surfaced in an Adam Joseph's PR, I think it's good to credit them somewhere in the file, pointing to their defunct PR or to point to the related work regarding this.

His (brilliant) idea was to accelerate further the evaluation of nixpkgs using sharding and GNU parallel, which was an implementation of nix-eval-jobs in pure Nix + 1 Bash utility.
