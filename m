From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve NixOS error messages for systemd.services config
Date: Mon, 10 Aug 2026 16:14:44 +0000
Message-ID: <275296.c5242886801@nixpkgs.nixlore.dev>
In-Reply-To: <275296@nixpkgs.nixlore.dev>
References: <275296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275296#issuecomment-5242886801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to replace this line https://github.com/NixOS/nixpkgs/blob/81788f7597ea358312f10f38300753746b2a90e4/nixos/lib/systemd-unit-options.nix#L391 with a proper type aka a submodule.
