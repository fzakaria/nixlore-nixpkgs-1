From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syslinux: fix submodule clone
Date: Mon, 03 Jun 2024 14:39:31 +0000
Message-ID: <316878.r2094073941@nixpkgs.nixlore.dev>
In-Reply-To: <316878@nixpkgs.nixlore.dev>
References: <316878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316878#pullrequestreview-2094073941
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested that it works in a `nix-shell` (with `unpackPhase` and `patchPhase`). Not sure I understand the problem, but being able to manipulate gnu-efi-src might be nice anyway, so LGTM.

Reviewed-by: raboof <raboof@users.noreply.github.com>
