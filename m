From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mealie: 1.2.0 -> 1.6.0
Date: Tue, 07 May 2024 23:49:45 +0000
Message-ID: <309671.c2099488045@nixpkgs.nixlore.dev>
In-Reply-To: <309671@nixpkgs.nixlore.dev>
References: <309671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309671#issuecomment-2099488045
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mealie happened to release v1.6.0 while this PR was in flight, so I've updated it to point to 1.6.0 now. The new version also works in my setup :tada:

For review, the changes needed between `1.5.1` and `1.6.0` were:

- Update the version number and hash (of course): https://github.com/NixOS/nixpkgs/pull/309671/commits/1bfeb7079b1e88008e2ca7ebc1f97209470ae751
- Add `pyjwt` as a new dependency: https://github.com/NixOS/nixpkgs/pull/309671/commits/8c92b3e076dd7d6f4e744c599114154388de6247
- Remove `python-jose` as a dependency, as it was replaced by `pyjwt` (see https://github.com/mealie-recipes/mealie/pull/3521): https://github.com/NixOS/nixpkgs/pull/309671/commits/193a5fe0edf1be0f15d6eb2f149187f774c698d6

Commits have been forced pushed to follow nixpkgs contributing guidelines.
