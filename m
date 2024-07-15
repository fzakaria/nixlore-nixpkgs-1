From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image.nix: avoid top-level with statement
Date: Mon, 15 Jul 2024 02:46:53 +0000
Message-ID: <327020.c2227619496@nixpkgs.nixlore.dev>
In-Reply-To: <327020@nixpkgs.nixlore.dev>
References: <327020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327020#issuecomment-2227619496
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw, `nix-build -A nixosTests.systemd-initrd-simple` is not a representative test, as it doesn't use `make-disk-image`. But `nixosTests.systemd-boot.basic` does, and that it works.
