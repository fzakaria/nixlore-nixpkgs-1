From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-restic-exporter: 1.4.0 -> 1.5.0
Date: Wed, 06 Mar 2024 01:12:56 +0000
Message-ID: <285807.c1979903533@nixpkgs.nixlore.dev>
In-Reply-To: <285807@nixpkgs.nixlore.dev>
References: <285807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285807#issuecomment-1979903533
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm the package builds successfully on aarch64-darwin and executes. `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 285807"` succeeded without errors. I can't judge the changes to the module, though.
