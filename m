From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: remove propagated-build-inputs when static
Date: Sun, 13 Jul 2025 17:33:30 +0000
Message-ID: <411293.c3067184894@nixpkgs.nixlore.dev>
In-Reply-To: <411293@nixpkgs.nixlore.dev>
References: <411293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411293#issuecomment-3067184894
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I get a big difference with the runtime dependency tree for `pkgsStatic.nixVersions.nixComponents_2_29.nix-cli`, not for the legacy packaging variants.

That being said, master branch at the moment fails for llhttp. (related: https://github.com/NixOS/nixpkgs/pull/424520)

Edit: And after that we seem to have a problem with perl.
