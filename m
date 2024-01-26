From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.cirq-ft: disable failing test
Date: Fri, 26 Jan 2024 20:49:05 +0000
Message-ID: <284087.c1912677492@nixpkgs.nixlore.dev>
In-Reply-To: <284087@nixpkgs.nixlore.dev>
References: <284087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284087#issuecomment-1912677492
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 284087` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python311Packages.cirq
- python311Packages.cirq-rigetti
- python311Packages.cirq-rigetti.dist
- python311Packages.cirq.dist
- python311Packages.pyquil
- python311Packages.pyquil.dist

  6 packages built:

- python311Packages.cirq-ft
- python311Packages.cirq-ft.dist
- python311Packages.cirq-google
- python311Packages.cirq-google.dist
- python311Packages.qcs-api-client
- python311Packages.qcs-api-client.dist
