From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapboard: add new maintainer
Date: Tue, 14 Jan 2025 09:39:28 +0000
Message-ID: <372739.c2589444138@nixpkgs.nixlore.dev>
In-Reply-To: <372739@nixpkgs.nixlore.dev>
References: <372739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372739#issuecomment-2589444138
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No it is not, the CI is failing: https://github.com/NixOS/nixpkgs/actions/runs/12764250949/job/35576045397?pr=372739

Try:
```
nix shell nixpkgs#nixfmt-rfc-style
nixfmt <path>
```
