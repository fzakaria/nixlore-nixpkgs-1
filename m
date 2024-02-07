From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] govee2mqtt: init at 2024.01.21-088d4ca8, nixos/govee2mqtt: init
Date: Wed, 07 Feb 2024 01:28:38 +0000
Message-ID: <285298.r1866706548@nixpkgs.nixlore.dev>
In-Reply-To: <285298@nixpkgs.nixlore.dev>
References: <285298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285298#pullrequestreview-1866706548
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.

Result of `nixpkgs-review pr 285298` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  1 package built:

- govee2mqtt

P.S.: is this expected?
```text
[nix-shell:~/.cache/nixpkgs-review/pr-285298]$ ./results/govee2mqtt/bin/govee -V
govee 0.1.0
```
