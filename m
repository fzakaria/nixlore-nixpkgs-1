From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Mon, 22 Jul 2024 00:29:27 +0000
Message-ID: <324693.c2241840991@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2241840991
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

- Merges Qubes patches.
- Builds with `systemdMinimal` instead of the full package.
- Re-enables hardening features.
- Rewrites flags in bash scripts to use their long variants.
- Disables Flask.
- Renames `4.18/4.18.nix` to `4.18/default.nix` per package naming guidelines.
- Improves the XSA `fetchPatch` wrapper to include meta attributes.
