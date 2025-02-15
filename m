From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 10.10.0 -> 11.0.0
Date: Sat, 15 Feb 2025 15:00:58 +0000
Message-ID: <375888.c2660961389@nixpkgs.nixlore.dev>
In-Reply-To: <375888@nixpkgs.nixlore.dev>
References: <375888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375888#issuecomment-2660961389
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that `nix build github:r-ryantm/nixpkgs/55402a8db5e222b356c9b9a592f270ddf8d34ba3#nixosTests.libvirtd -o libvirt-v11-test` exits with a zero exit code, but there's nothing in the output directory (I am new to these test so IDK if that is a success or not). Store path is `/nix/store/7xzlyahg5dqg9msp8kc18yn2py2brly5-vm-test-run-libvirtd`.

When swapping out my nixpkgs in flake.nix with `github:r-ryantm/nixpkgs/55402a8db5e222b356c9b9a592f270ddf8d34ba3` and rebuilding my system configuration, creating and running a VM via `virt-manager` still works as intended.
![Screenshot_20250215_155622](https://github.com/user-attachments/assets/a2fdbe3f-1d57-4b73-bdb3-8cc829886d71)
