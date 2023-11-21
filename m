From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tensorflow-probability: 0.21.0 -> 0.24.0
Date: Tue, 21 Nov 2023 09:41:42 +0000
Message-ID: <268911.c1820563374@nixpkgs.nixlore.dev>
In-Reply-To: <268911@nixpkgs.nixlore.dev>
References: <268911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268911#issuecomment-1820563374
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 268911` at 3d63be6b run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.tensorflow-probability
- python310Packages.trfl
- python311Packages.tensorflow-probability
- python311Packages.trfl

--------

Result of `nixpkgs-review pr 268911` at 3d63be6b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.distrax
- python310Packages.rlax
- python311Packages.distrax
- python311Packages.rlax

  2 packages failed to build:

- python310Packages.trfl <https://gist.github.com/natsukium/9df5fb01e743a81ea42a4ad56121158c>
- python311Packages.trfl <https://gist.github.com/natsukium/39d5ae17a2adad4623ae20bf0f944a1a>

  2 packages built successfully:

- python310Packages.tensorflow-probability
- python311Packages.tensorflow-probability
