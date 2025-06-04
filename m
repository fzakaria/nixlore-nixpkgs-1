From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Wed, 04 Jun 2025 02:11:45 +0000
Message-ID: <413097.c2938080633@nixpkgs.nixlore.dev>
In-Reply-To: <413097@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#issuecomment-2938080633
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supporting `meta.teams` proved quite simple, but i don't do the same merging logic into `meta.maintainers` that derivations do. I extended the example jq invocation to compensate.

> I think this broke support for nixos tests.

That is due to 

> Re failure modes: Can we do a check for the file's name in module-list.nix? If not in there, don't even try?

I added a comment about how `--force` bypasses the check.
