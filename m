From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 257.5 -> 257.6
Date: Thu, 29 May 2025 22:20:34 +0000
Message-ID: <412147.c2920711957@nixpkgs.nixlore.dev>
In-Reply-To: <412147@nixpkgs.nixlore.dev>
References: <412147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412147#issuecomment-2920711957
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran all the passthru tests, here are the fails:
```
┃ ⚠ vm-test-run-systemd-journal-gateway failed with exit code 1 after ⏱ 1h23m32s
┃ ⚠ vm-test-run-systemd-shutdown failed with exit code 1 after ⏱ 1h20m24s
┃ ⚠ vm-test-run-systemd-shutdown failed with exit code 1 after ⏱ 1h20m26s
┃ ⚠ vm-test-run-installer-bcachefs-encrypted failed with exit code 1 after ⏱ 1h25m59s
┃ ⚠ vm-test-run-installer-luksroot-format2 failed with exit code 1 after ⏱ 1h5m46s
┃ ⚠ vm-test-run-installer-luksroot-format1 failed with exit code 1 after ⏱ 1h14m2s
┃ ⚠ vm-test-run-installer-luksroot-format1 failed with exit code 1 after ⏱ 1h13m54s
┃ ⚠ vm-test-run-installer-bcachefs-simple failed with exit code 143 after ⏱ 1h25m40s
┃ ⚠ vm-test-run-networkd failed with exit code 143 after ⏱ 1h25m40s
┃ ⚠ vm-test-run-systemd-initrd-vconsole failed with exit code 143 after ⏱ 1h23m50s
┃ ⚠ vm-test-run-systemd-networkd-vrf failed with exit code 143 after ⏱ 1h21m24s
┃ ⚠ vm-test-run-systemd-repart-create-root failed with exit code 143 after ⏱ 1h20m33s
┃ ⚠ vm-test-run-installer-clevis-bcachefs failed with exit code 143 after ⏱ 1h17m13s
┃ ⚠ vm-test-run-installer-clevis-luks failed with exit code 143 after ⏱ 1h14m8s
┃ ⚠ vm-test-run-installer-clevis-zfs-parent-dataset-fallback failed with exit code 143 after ⏱ 1h14m5s
┃ ⚠ vm-test-run-systemd-repart-after-initrd failed with exit code 1 after ⏱ 3m21s
```
most of these are timeouts and might not actually be broken.
