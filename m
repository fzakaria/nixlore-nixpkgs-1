From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] jetbrains: add and improve tests
Date: Sun, 04 May 2025 09:57:22 +0000
Message-ID: <403994.rc2072573680@nixpkgs.nixlore.dev>
In-Reply-To: <403994.patch.b9b40bcd13ce@nixpkgs.nixlore.dev>
References: <403994@nixpkgs.nixlore.dev> <403994.patch.b9b40bcd13ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403994#discussion_r2072573680
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/jetbrains/plugins-available.nix b/nixos/tests/jetbrains/plugins-available.nix

The whole point of this nixos test is just ensuring some files and links exist in a derivation. You could write a `runCommand` for this, `touch $out` if it succeeds, and fail otherwise. This way we don't have to spawn a virtual machine.
