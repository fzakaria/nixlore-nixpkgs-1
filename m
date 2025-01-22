From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vigra: unstable-2022-01-11 -> 1.12.1
Date: Wed, 22 Jan 2025 16:13:57 +0000
Message-ID: <375773.c2607669771@nixpkgs.nixlore.dev>
In-Reply-To: <375773@nixpkgs.nixlore.dev>
References: <375773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375773#issuecomment-2607669771
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any reason blocking the tests to run for this package? It would be easier for reviewers to approve a change with the checks.

I don't know :-) This package is affected by the switch from openexr 2 to 3. We were packaging an unstable version and apparently nobody has significantly touched this since 2022... I'll address your comments and will try dependent project to see if they seems to work correctly.
