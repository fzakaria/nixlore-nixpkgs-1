From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: fix Windows build and set meta.platforms
Date: Wed, 05 Feb 2025 09:42:11 +0000
Message-ID: <378959.r2595135157@nixpkgs.nixlore.dev>
In-Reply-To: <378959@nixpkgs.nixlore.dev>
References: <378959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378959#pullrequestreview-2595135157
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Doesn't evaluate:

```
error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "writableTmpDirAsHomeHook" at /home/ma27/Projects/nixpkgs/pkgs/by-name/ri/ripgrep/package.nix:11'
```

Neither when setting `crossSystem.config` to a Windows system.

EDIT: ohhh just not on the revision this is on. Let me re-check, one sec.
