From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd/repart: add extraArgs option and Encrypt=tpm2 test
Date: Mon, 07 Jul 2025 19:06:37 +0000
Message-ID: <422511.r2995007833@nixpkgs.nixlore.dev>
In-Reply-To: <422511@nixpkgs.nixlore.dev>
References: <422511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422511#pullrequestreview-2995007833
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixosTests.systemd-repart.after-initrd` seems to be quite flaky, failing somewhere between 25-33% of all runs for me. But this seems to be true on current `master` as well, as I just checked.

The new `encrypt-tpm2` test seems to work reliably and the flag surely is useful.

Reviewed-by: phaer <phaer@users.noreply.github.com>
