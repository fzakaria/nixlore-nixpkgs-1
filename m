From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-01-06
Date: Thu, 09 Jan 2025 17:50:27 +0000
Message-ID: <371501.c2580920875@nixpkgs.nixlore.dev>
In-Reply-To: <371501@nixpkgs.nixlore.dev>
References: <371501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371501#issuecomment-2580920875
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-small channel blockers:
- [x] `nix build -f pkgs/top-level/release.nix release-checks` still broken in a weird way
  https://hydra.nixos.org/build/284315748/nixlog/1/tail
  130a10524873af7f4e2bc100cd94ef4be43ce3a5
- [x] `nixosTests.containers-imperative` is also still broken with this error
  https://hydra.nixos.org/build/284315806/nixlog/1408/tail
