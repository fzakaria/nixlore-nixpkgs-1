From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sat, 04 Oct 2025 17:31:00 +0000
Message-ID: <388463.c3368433278@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3368433278
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> uhh what does this even mean? as far as I can see I never touched the envoy part & this branch is rebased on top of master...

The envoy bit was deleted, but it's still in your branch. So also delete it on your side while keeping the dovecot packages.
See https://github.com/NixOS/nixpkgs/commit/5ee06ac3ee5e43940ae03cdcfe766a0112b04765#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L9574-L9577
