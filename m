From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: 0-unstable-2025-04-23 -> 0-unstable-2025-05-27
Date: Sun, 15 Jun 2025 22:21:03 +0000
Message-ID: <411032.c2974721526@nixpkgs.nixlore.dev>
In-Reply-To: <411032@nixpkgs.nixlore.dev>
References: <411032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411032#issuecomment-2974721526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now somehow draw in development packages through the wrappers.

```
/nix/store/kija1lfi5an8xaw76yrljbfy07j0m4n5-hydra-0-unstable-2025-05-27/bin/hydra-send-stats
21:PERL5LIB=${PERL5LIB/':''/nix/store/92qg91y4b7waxh863fpny6qpkzmps3gz-nix-2.29.0+4-dev/lib/perl5/site_perl'':'/':'}
```
