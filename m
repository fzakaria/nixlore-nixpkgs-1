From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udp-over-tcp: init at 0.4.0 (+ nixos/udp-over-tcp)
Date: Sun, 07 Dec 2025 16:27:50 +0000
Message-ID: <418826.c3622459765@nixpkgs.nixlore.dev>
In-Reply-To: <418826@nixpkgs.nixlore.dev>
References: <418826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418826#issuecomment-3622459765
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 418826`
Commit: `9df28494099473be099da418e4ef09d6d0a72d2b`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- udp-over-tcp

Tests succeed:
```
# nix-build -A nixosTests.udp-over-tcp
(finished: cleanup, in 0.02 seconds)
/nix/store/sn238w69q3jmap59018ylv6plvy1akvy-vm-test-run-udp-over-tcp
```
