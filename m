From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: allow using switch-to-configuration-ng
Date: Tue, 27 May 2025 15:42:51 +0000
Message-ID: <411422.c2913065913@nixpkgs.nixlore.dev>
In-Reply-To: <411422@nixpkgs.nixlore.dev>
References: <411422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411422#issuecomment-2913065913
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build -f . nixosTests.qemu-vm-external-disk-image -L --no-link` fails

Edit: it is failing on master as well.
