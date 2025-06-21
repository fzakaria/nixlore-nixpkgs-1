From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 9.3.3 -> 9.3.4
Date: Sat, 21 Jun 2025 16:24:34 +0000
Message-ID: <418599.c2993659523@nixpkgs.nixlore.dev>
In-Reply-To: <418599@nixpkgs.nixlore.dev>
References: <418599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418599#issuecomment-2993659523
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[johnrtitor@build01:~/nixpkgs]$ nix build "github:nixos/nixpkgs/refs/pull/418599/merge#limine.passthru.tests.secureBoot" --print-out-paths            
/nix/store/1r26a6f9rm5b5nc8ykcdsm681salls2l-vm-test-run-secureBoot

[johnrtitor@build01:~/nixpkgs]$ nix build "github:nixos/nixpkgs/refs/pull/418599/merge#limine.passthru.tests.secureBoot" --print-out-paths            
/nix/store/1r26a6f9rm5b5nc8ykcdsm681salls2l-vm-test-run-secureBoot

[johnrtitor@build01:~/nixpkgs]$ nix build "github:nixos/nixpkgs/refs/pull/418599/merge#limine.passthru.tests.checksum" --print-out-paths            
/nix/store/h3dnzdpyg409cy7sjw1xichwjj5wdd69-vm-test-run-checksum

[johnrtitor@build01:~/nixpkgs]$ nix build "github:nixos/nixpkgs/refs/pull/418599/merge#limine.passthru.tests.uefi" --print-out-paths            
/nix/store/9crj5l7jr5fnqp2c9yvqnkf0n84s95yp-vm-test-run-uefi

[johnrtitor@build01:~/nixpkgs]$ nix build "github:nixos/nixpkgs/refs/pull/418599/merge#limine.passthru.tests.bios" --print-out-paths            
/nix/store/602lzmdggplj40hrn0dpjh7drw1xgwrl-vm-test-run-bios

```
