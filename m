From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Partially revert: "treewide: support NIX_SSL_CERT_FILE as an impureEnvVar"
Date: Sat, 26 Apr 2025 10:47:35 +0000
Message-ID: <401917.c2832029184@nixpkgs.nixlore.dev>
In-Reply-To: <401917@nixpkgs.nixlore.dev>
References: <401917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401917#issuecomment-2832029184
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be okay with not reverting it, I mainly just wanted to start a discussion and speed things up.

I'm still experimenting with the viability of the Nix-side fix.

Also, @timbertson could you show us how you're configuring `NIX_SSL_CERT_FILE` to be used by the FOD builders? I'm assuming you're setting that env-var on the daemon in some way.
