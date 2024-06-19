From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libimobiledevice: 1.3.0-date=2023-04-30 -> 1.3.0-unstable-2024-05-20, libimobiledevice-glue: 1.2.0 -> 1.3.0
Date: Wed, 19 Jun 2024 16:29:45 +0000
Message-ID: <320999.r2128720959@nixpkgs.nixlore.dev>
In-Reply-To: <320999@nixpkgs.nixlore.dev>
References: <320999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320999#pullrequestreview-2128720959
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`libimobiledevice-glue` update script is pending

My suggestion: (I have tested and it works.)

> passthru.updateScript = nix-update-script { };

Note: You have to add `nix-update-script` argument to package.

Test with:

> nix-shell maintainers/scripts/update.nix --argstr package libimobiledevice-glue

More information:
https://nixos.org/manual/nixpkgs/unstable/#var-passthru-updateScript
