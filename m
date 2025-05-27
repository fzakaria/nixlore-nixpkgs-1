From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: 202411 -> 202505
Date: Tue, 27 May 2025 20:04:45 +0000
Message-ID: <387349.c2913877373@nixpkgs.nixlore.dev>
In-Reply-To: <387349@nixpkgs.nixlore.dev>
References: <387349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387349#issuecomment-2913877373
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
𑁱 nom build -f nixos/release-small.nix nixos.tests.installer.simpleUefiSystemdBoot.x86_64-linux --print-out-paths
/nix/store/ia37m35pmfdmak03dsc5rwhxfwb3p88i-vm-test-run-installer-simpleUefiSystemdBoot
𑁱 nom build -f nixos/release-small.nix nixos.tests.installer.simpleUefiSystemdBoot.aarch64-linux --print-out-paths
/nix/store/f0mqag4gcji1bykp6m726pq53p2ns76c-vm-test-run-installer-simpleUefiSystemdBoot
```

This looks good from all my tests. Ping @mjoerg
