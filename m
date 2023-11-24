From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.frozendict: 2.3.8 -> 2.3.9
Date: Fri, 24 Nov 2023 03:41:51 +0000
Message-ID: <269547.c1825112198@nixpkgs.nixlore.dev>
In-Reply-To: <269547@nixpkgs.nixlore.dev>
References: <269547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269547#issuecomment-1825112198
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 269547` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

`bsuite` is broken on hydra, and `rlax` depends on `bsuite`
