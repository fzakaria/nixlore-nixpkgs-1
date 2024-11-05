From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages.pg_net: 0.8.0 -> 0.11.0
Date: Tue, 05 Nov 2024 07:12:19 +0000
Message-ID: <353532.c2456402102@nixpkgs.nixlore.dev>
In-Reply-To: <353532@nixpkgs.nixlore.dev>
References: <353532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353532#issuecomment-2456402102
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now you have 4 commits, but we can't merge like that. Please rebase your branch, so that you have three commits:
- `postgresqlPackages.pg_net: 0.8.0 -> 0.11.0`
- `postgresqlPackages.pg_net: add samrose as maintainer` (note it's fine to add yourself in this PR, I just meant it to be a separate commit)
- `postgresqlPackages.pg_net: nixfmt`

Please also change the PR title accordingly (with the postgreslPackages prefix). I wasn't able to find this PR when just searching for "postgresql" the first time, it didn't show up. Also some of the CI depends on the commits' prefixes, IIRC.
