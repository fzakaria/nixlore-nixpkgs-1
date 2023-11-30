From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.frozendict: 2.3.8 -> 2.3.9
Date: Thu, 30 Nov 2023 14:29:38 +0000
Message-ID: <269547.r1757598398@nixpkgs.nixlore.dev>
In-Reply-To: <269547@nixpkgs.nixlore.dev>
References: <269547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269547#pullrequestreview-1757598398
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good. too bad upstream doesn't provide the logic to select between the optimized vs non-optimized implementation based on python version. the only issue i see with the script is if the upstream paths change for some reason then the build will silently generate the pure python implementation for all targets, which seems undesirable.

Result of `nixpkgs-review pr 269547` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- python310Packages.bsuite
- python310Packages.bsuite.dist
- python310Packages.qiskit
- python310Packages.qiskit-finance
- python310Packages.qiskit-finance.dist
- python310Packages.qiskit.dist
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.qiskit
- python311Packages.qiskit-finance
- python311Packages.qiskit-finance.dist
- python311Packages.qiskit.dist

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

Reviewed-by: ghost <ghost@users.noreply.github.com>
