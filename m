From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: allow using switch-to-configuration-ng
Date: Tue, 27 May 2025 16:07:56 +0000
Message-ID: <411422.c2913154871@nixpkgs.nixlore.dev>
In-Reply-To: <411422@nixpkgs.nixlore.dev>
References: <411422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411422#issuecomment-2913154871
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ echo -en "external-disk-image store restrictnetwork volatile-root" | xargs -I{} -d' ' nix build -f . 'nixosTests.qemu-vm-{}' --print-out-paths
/nix/store/jn42kdpwhz9chz2blflgibfsy6f48lr3-vm-test-run-qemu-vm-external-disk-image
/nix/store/9vs75c3s2jlr4c2d945yi4ds4bv15jfm-vm-test-run-qemu-vm-store
/nix/store/z9g9xr57n4q66w9kk8fb4k95ymfkl2dr-vm-test-run-qemu-vm-restrictnetwork
/nix/store/v2bqjyj9jj8cgi9rg409w0vz0vlvki55-vm-test-run-qemu-vm-volatile-root
```
