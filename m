From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cdecl: adopt, migrate to by-name, reformat, modernize, update source, 2.5 -> 2.5-unstable-2024-05-07, add check phase
Date: Wed, 08 May 2024 16:14:17 +0000
Message-ID: <309718.c2100932814@nixpkgs.nixlore.dev>
In-Reply-To: <309718@nixpkgs.nixlore.dev>
References: <309718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309718#issuecomment-2100932814
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is updating to an unstable version strictly necessary for fixing the package?

No, but the package does not have a versioning upstream. 
The first commit which is 9 years old, already is at version `2.5` (in the README.md), and there is no `2.5` tag on the repo.

Since it is better to use `fetchFromGitHub` because the repository is available, it make sense to also choose a more up to date commit

Latest commit also rename `restrict` variables so it doesn't have to rely on C89
