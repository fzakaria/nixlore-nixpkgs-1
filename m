From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: support `systemd-veritysetup-generator`
Date: Wed, 24 Apr 2024 08:33:11 +0000
Message-ID: <305999.rc1577505843@nixpkgs.nixlore.dev>
In-Reply-To: <305999.patch.7950d4b85b30@nixpkgs.nixlore.dev>
References: <305999@nixpkgs.nixlore.dev> <305999.patch.7950d4b85b30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305999#discussion_r1577505843
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/verity-protected-root.nix b/nixos/tests/verity-protected-root.nix

This can be done much simpler, by avoiding to build full images. See: https://github.com/nikstur/nix-store-veritysetup-generator/blob/main/nix/tests/nix-store-veritysetup-generator.nix
