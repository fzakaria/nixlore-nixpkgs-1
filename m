From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: 202408.01 -> 202411
Date: Mon, 25 Nov 2024 17:47:11 +0000
Message-ID: <358771.r2459207068@nixpkgs.nixlore.dev>
In-Reply-To: <358771@nixpkgs.nixlore.dev>
References: <358771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358771#pullrequestreview-2459207068
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me.

Also passed the incus VM tests on x86
```
nom-build -A incus.passthru.tests.virtual-machine -A incus-lts.passthru.tests.virtual-machine
/nix/store/0xnxfvhjla96qigvk7qhadv2dkjjjkc4-vm-test-run-incus-virtual-machine
/nix/store/776sa33mmvp8kxp642y07dn163ilhmfj-vm-test-run-incus-virtual-machine
```

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
