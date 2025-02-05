From: "Anhsirkz" <Anhsirkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-env not working as expected; might be broken?
Date: Wed, 05 Feb 2025 22:16:36 +0000
Message-ID: <371239.c2638163981@nixpkgs.nixlore.dev>
In-Reply-To: <371239@nixpkgs.nixlore.dev>
References: <371239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371239#issuecomment-2638163981
X-GitHub-Login: Anhsirkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script `curl --proto '=https' --tlsv1.2 -sSf -L https://github.com/NixOS/nix/raw/master/scripts/sequoia-nixbld-user-migration.sh | bash -` from
https://github.com/NixOS/nix/issues/10892 Did *not* work.
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.23.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `~/.nix-defexpr/channels/nixpkgs`

I updated my computer to a newer version of MacOS.
Notice the change in `sandbox` and `multi-user?` after running the  script ?!
