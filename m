From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types.nix: allow CA paths in `pathInStore`
Date: Mon, 10 Feb 2025 15:05:37 +0000
Message-ID: <377007.r2606139019@nixpkgs.nixlore.dev>
In-Reply-To: <377007@nixpkgs.nixlore.dev>
References: <377007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377007#pullrequestreview-2606139019
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you please leave a test for the old and new functionality in `lib/tests/misc.nix` 

Roberts suggestion seems fine to me.

but lets keep in mind to keep this pr focused
[one-pr-for-a-change](https://github.com/NixOS/nixpkgs/blob/master/lib/README.md#make-one-pr-for-each-change)
