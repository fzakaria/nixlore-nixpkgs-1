From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 9.3.4 -> 9.4.0
Date: Thu, 10 Jul 2025 21:52:57 +0000
Message-ID: <424091.c3059219693@nixpkgs.nixlore.dev>
In-Reply-To: <424091@nixpkgs.nixlore.dev>
References: <424091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424091#issuecomment-3059219693
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/424091/head#limine.passthru.tests.bios --print-out-paths
/nix/store/qanqq111y5y72gi09bvx2l1lk94h0mhd-vm-test-run-bios


[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/424091/head#limine.passthru.tests.uefi --print-out-paths
/nix/store/yhqdkvnlg3cj6kkh5p5rn40kgnwjy55h-vm-test-run-uefi


[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/424091/head#limine.passthru.tests.specialisations --print-out-paths
/nix/store/icnblipqw7h83akn3sdbbhlhllvfyvf3-vm-test-run-specialisations

[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/424091/head#limine.passthru.tests.secureBoot --print-out-paths
/nix/store/ax3xvvrsw65j11aqz4ljf7ivpw4ssr8b-vm-test-run-secureBoot

[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/424091/head#limine.passthru.tests.checksum --print-out-paths
/nix/store/3brassvpkxi65p2iv4hpbljp9jc3anxk-vm-test-run-checksum

```
