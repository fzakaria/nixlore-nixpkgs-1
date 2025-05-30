From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexttrace: fix darwin build by adding -checklinkname=0 flag
Date: Fri, 30 May 2025 13:31:21 +0000
Message-ID: <402975.r2881376842@nixpkgs.nixlore.dev>
In-Reply-To: <402975@nixpkgs.nixlore.dev>
References: <402975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402975#pullrequestreview-2881376842
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approved, as the same flag is added for all environment in upstream: https://github.com/nxtrace/NTrace-core/commit/69588b0d14187ee00f48aa04e5617256148c3ecf

/cc maintainer @sharzy

@xxxbrian Please run `nixfmt pkgs/by-name/ne/nexttrace/package.nix` to clear the CI failure on nix formatting check.

Reviewed-by: codgician <codgician@users.noreply.github.com>
