From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace substituteAll with replaceVars (the end)
Date: Sun, 02 Feb 2025 09:45:55 +0000
Message-ID: <376800.rc1938448462@nixpkgs.nixlore.dev>
In-Reply-To: <376800.rc1938363549@nixpkgs.nixlore.dev>
References: <376800@nixpkgs.nixlore.dev> <376800.rc1938363549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376800#discussion_r1938448462
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix

The above is for nixos modules. There are more cases in `pkgs/`, which can't be tested automatically, but they had already made their way onto the exclusion list in https://github.com/technowledgy/refactor-tractor/blob/75d704f0608c9b22ceed9548944d28c787c93607/scripts/build-replace-vars.nu#L37-L48. I'm fairly certain that I did check those... but I better do so again.
