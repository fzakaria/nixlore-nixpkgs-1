From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace substituteAll with replaceVars (the end)
Date: Tue, 28 Jan 2025 19:56:04 +0000
Message-ID: <376800.c2619934470@nixpkgs.nixlore.dev>
In-Reply-To: <376800@nixpkgs.nixlore.dev>
References: <376800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376800#issuecomment-2619934470
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like the pattern `pkgs.substituteAll` is not detected properly, yet. There are a few matches in `nixos/...`, but they have not been replaced here.

Did that now, based on https://github.com/technowledgy/refactor-tractor/commit/75d704f0608c9b22ceed9548944d28c787c93607.

Rebased on the latest merge-base. Two more conflicts:

```
pkgs/development/python-modules/numba/default.nix
pkgs/development/python-modules/python-vlc/default.nix 
```

Removed those from this PR again, will handle those later.
