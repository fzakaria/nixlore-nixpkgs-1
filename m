From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: support ignoreSingleFileOutputs (resumed)
Date: Tue, 05 Nov 2024 10:38:05 +0000
Message-ID: <353752.c2456821733@nixpkgs.nixlore.dev>
In-Reply-To: <353752@nixpkgs.nixlore.dev>
References: <353752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353752#issuecomment-2456821733
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be cool to have this because it's not possible from pure nix to know wether a derivation is a single file.

I think we should enforce a policy to exclude all single-file outputs from `meta.outputsToInstall` for all packages exposed under `pkgs` with `recurseIntoAttrs` in the long run, but it is also crucial for `buildEnv` to be flexible enough to ignore those single-file outputs.
