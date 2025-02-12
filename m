From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] ofono: 2.3 -> 2.14, fix some CVEs
Date: Wed, 12 Feb 2025 22:07:07 +0000
Message-ID: <381553.c2654947047@nixpkgs.nixlore.dev>
In-Reply-To: <381553@nixpkgs.nixlore.dev>
References: <381553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381553#issuecomment-2654947047
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
checking for ell >= 0.70... no
configure: error: Embedded Linux library >= 0.70 is required
```

Seems like this would need a backport of #354415 to staging-24.11. [Changelog of that bump](https://git.kernel.org/pub/scm/libs/ell/ell.git/tree/ChangeLog?h=0.70) looks unproblematic to someone unfamiliar with the project?
