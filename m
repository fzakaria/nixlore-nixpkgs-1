From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 9.3.2 -> 9.3.3
Date: Wed, 28 May 2025 16:04:48 +0000
Message-ID: <411678.r2875662633@nixpkgs.nixlore.dev>
In-Reply-To: <411678@nixpkgs.nixlore.dev>
References: <411678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411678#pullrequestreview-2875662633
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
$ nix-build -A nixosTests.limine
/nix/store/fd2hy78xrlj6bmbwgjdnx9n59znigv8b-vm-test-run-bios
/nix/store/cj4461fyjw52khs6p2hfnw0vh17qiz4n-vm-test-run-checksum
/nix/store/9hzjx9jjzrqbrpr1bjlif9afq9ydyc2w-vm-test-run-secureBoot
/nix/store/y75bp9lns6i2cbxxvyimw5lb5fbfizc6-vm-test-run-specialisations
/nix/store/89y11mcxm761y37wnb6f684dxvp17r8p-vm-test-run-uefi
```

Reviewed-by: phanirithvij <phanirithvij@users.noreply.github.com>
