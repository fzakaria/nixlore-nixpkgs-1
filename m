From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ligo: remove at 1.7.1
Date: Tue, 03 Jun 2025 02:36:33 +0000
Message-ID: <413445.r2890399411@nixpkgs.nixlore.dev>
In-Reply-To: <413445@nixpkgs.nixlore.dev>
References: <413445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413445#pullrequestreview-2890399411
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Per https://github.com/NixOS/nixpkgs/tree/master/pkgs#steps-to-remove-a-package-from-nixpkgs, this PR should include in `pkgs/top-level/aliases.nix` an alias for the removed packages, which should throw an exception.
