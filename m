From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system-path: add overrides
Date: Fri, 13 Jun 2025 17:06:14 +0000
Message-ID: <415090.c2970986543@nixpkgs.nixlore.dev>
In-Reply-To: <415090@nixpkgs.nixlore.dev>
References: <415090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415090#issuecomment-2970986543
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27, the commit `nixos/system-path: allow users to override priority for requiredPackages` exists so that one can easily override the priority of `requiredPackages` without having to do it manually for every package. I also wanted to find what paths are conflicting by setting the `ignoreCollisions` attribute's value to `false` but found no way to override it (like a derivation) and that is why commit `nixos/system-path: make system.path overridable` exists. I tried my best to explain this in the commit messages themselves.
