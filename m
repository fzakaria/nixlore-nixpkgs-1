From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: 202411 -> 202505
Date: Tue, 27 May 2025 19:08:16 +0000
Message-ID: <387349.c2913661763@nixpkgs.nixlore.dev>
In-Reply-To: <387349@nixpkgs.nixlore.dev>
References: <387349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387349#issuecomment-2913661763
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated, and added to tests the failure which caused the revert before.

x86_64-linux
```
𑁱 nom build -f . edk2.tests --print-out-paths
/nix/store/3z7l90pc8am4vhz4679a1yqrkjwrzl9p-vm-test-run-boot-uefi-cdrom
/nix/store/0b55kyqdb03hfrar346v7qq9i5s668mj-vm-test-run-systemd-boot-extra-entries
```

aarch64-linux
```
𑁱 nom build -f . edk2.tests --print-out-paths
/nix/store/y4amv8444y9sr6nf5nfaf87v0zg46v2j-vm-test-run-boot-uefi-cdrom
/nix/store/wsllsmy67fidh08w453jq6n6qc9c4lsp-vm-test-run-systemd-boot-extra-entries
```
