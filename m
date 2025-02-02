From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace substituteAll with replaceVars (the end)
Date: Sun, 02 Feb 2025 09:44:28 +0000
Message-ID: <376800.rc1938448139@nixpkgs.nixlore.dev>
In-Reply-To: <376800.rc1938363549@nixpkgs.nixlore.dev>
References: <376800@nixpkgs.nixlore.dev> <376800.rc1938363549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376800#discussion_r1938448139
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix

Yup, this is one of the cases that can't be tested with `build-replace-vars`. The other two are in:
- nixos/modules/installer/tools/tools.nix
- nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix

Good catch, I apparently didn't test the exceptions, yet.
