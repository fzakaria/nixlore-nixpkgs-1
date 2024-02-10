From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages: don't use pydantic_1
Date: Sat, 10 Feb 2024 19:32:00 +0000
Message-ID: <287534.c1937102720@nixpkgs.nixlore.dev>
In-Reply-To: <287534@nixpkgs.nixlore.dev>
References: <287534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287534#issuecomment-1937102720
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 287534` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- python311Packages.cirq
- python311Packages.cirq-rigetti
- python311Packages.cirq-rigetti.dist
- python311Packages.cirq.dist
- python311Packages.pycfmodel
- python311Packages.pycfmodel.dist
- python311Packages.pyquil
- python311Packages.pyquil.dist
- python311Packages.stravalib
- python311Packages.stravalib.dist
- python312Packages.pycfmodel
- python312Packages.pycfmodel.dist

  11 packages built:

- cfripper
- cfripper.dist
- home-assistant-component-tests.openexchangerates
- python311Packages.aioopenexchangerates
- python311Packages.aioopenexchangerates.dist
- python311Packages.qcs-api-client
- python311Packages.qcs-api-client.dist
- python312Packages.aioopenexchangerates
- python312Packages.aioopenexchangerates.dist
- python312Packages.qcs-api-client
- python312Packages.qcs-api-client.dist
