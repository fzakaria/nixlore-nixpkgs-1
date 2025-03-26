From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: fix to detect CUDA libraries
Date: Wed, 26 Mar 2025 02:10:18 +0000
Message-ID: <392458.c2753060560@nixpkgs.nixlore.dev>
In-Reply-To: <392458@nixpkgs.nixlore.dev>
References: <392458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392458#issuecomment-2753060560
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 392458 --extra-nixpkgs-config '{ cudaSupport = true; }' --package sunshine --package nixosTests.sunshine`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.sunshine

  :white_check_mark: 1 package built:

- sunshine
