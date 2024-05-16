From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.quil: fix build on Darwin
Date: Thu, 16 May 2024 09:37:29 +0000
Message-ID: <312021.c2114704252@nixpkgs.nixlore.dev>
In-Reply-To: <312021@nixpkgs.nixlore.dev>
References: <312021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312021#issuecomment-2114704252
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 312021` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python311Packages.cirq
- python311Packages.cirq-rigetti
- python311Packages.cirq-rigetti.dist
- python311Packages.cirq.dist
- python312Packages.cirq
- python312Packages.cirq-rigetti
- python312Packages.cirq-rigetti.dist
- python312Packages.cirq.dist

  16 packages built:

- python311Packages.pyquil
- python311Packages.pyquil.dist
- python311Packages.qcs-api-client
- python311Packages.qcs-api-client.dist
- python311Packages.qcs-sdk-python
- python311Packages.qcs-sdk-python.dist
- python311Packages.quil
- python311Packages.quil.dist
- python312Packages.pyquil
- python312Packages.pyquil.dist
- python312Packages.qcs-api-client
- python312Packages.qcs-api-client.dist
- python312Packages.qcs-sdk-python
- python312Packages.qcs-sdk-python.dist
- python312Packages.quil
- python312Packages.quil.dist
