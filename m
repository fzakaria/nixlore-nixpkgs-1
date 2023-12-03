From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.frozendict: 2.3.9 -> 2.3.10
Date: Sun, 03 Dec 2023 15:15:47 +0000
Message-ID: <271608.c1837512895@nixpkgs.nixlore.dev>
In-Reply-To: <271608@nixpkgs.nixlore.dev>
References: <271608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271608#issuecomment-1837512895
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 271608` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python310Packages.qiskit
- python310Packages.qiskit-finance
- python310Packages.qiskit-finance.dist
- python310Packages.qiskit.dist
- python311Packages.qiskit
- python311Packages.qiskit-finance
- python311Packages.qiskit-finance.dist
- python311Packages.qiskit.dist

  8 packages failed to build:

- python310Packages.bsuite
- python310Packages.bsuite.dist
- python310Packages.rlax
- python310Packages.rlax.dist
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.rlax
- python311Packages.rlax.dist

  24 packages built:

- markdown-anki-decks
- markdown-anki-decks.dist
- nitrokey-app2
- nitrokey-app2.dist
- octoprint
- octoprint.dist
- pynitrokey
- pynitrokey.dist
- python310Packages.frozendict
- python310Packages.frozendict.dist
- python310Packages.genanki
- python310Packages.genanki.dist
- python310Packages.pycardano
- python310Packages.pycardano.dist
- python310Packages.yfinance
- python310Packages.yfinance.dist
- python311Packages.frozendict
- python311Packages.frozendict.dist
- python311Packages.genanki
- python311Packages.genanki.dist
- python311Packages.pycardano
- python311Packages.pycardano.dist
- python311Packages.yfinance
- python311Packages.yfinance.dist

Breakages are present on master.

bsuite: https://hydra.nixos.org/build/243097922
rlax: https://hydra.nixos.org/build/243106878

LGTM
