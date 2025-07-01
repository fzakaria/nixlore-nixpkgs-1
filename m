From: "sxmair" <sxmair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jib-cli: init at 0.13.0
Date: Tue, 01 Jul 2025 07:39:47 +0000
Message-ID: <421200.c3022329322@nixpkgs.nixlore.dev>
In-Reply-To: <421200@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200#issuecomment-3022329322
X-GitHub-Login: sxmair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ryand56 I am currently unable to run `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 421200"` or `nix-build -A jib-cli` locally due to bootstrap issues on my environment, but CI confirms that the package builds successfully on all supported platforms (x86_64-linux, aarch64-linux, x86_64-darwin, aarch64-darwin).

Let me know if there are any further checks you would like me to perform, or if this is sufficient for merge. Thank you!
