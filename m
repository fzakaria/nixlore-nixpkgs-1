From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openexr: change default version from 2 to 3
Date: Fri, 04 Apr 2025 00:19:33 +0000
Message-ID: <367406.c2777260112@nixpkgs.nixlore.dev>
In-Reply-To: <367406@nixpkgs.nixlore.dev>
References: <367406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367406#issuecomment-2777260112
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@autra Do you have a list of packages whose (directly depending) `openexr` version is changed in this PR? We could tag the maintainers of those packages.

Treewide PRs like this is prone to merge conflicts during prolonged reviewing. Let's merge it before the feature freeze to make the upcoming release more secure.
