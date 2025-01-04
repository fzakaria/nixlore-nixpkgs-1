From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dashy-ui: The engine "node" is incompatible with this module.
Date: Sat, 04 Jan 2025 06:17:09 +0000
Message-ID: <370453.c2570233318@nixpkgs.nixlore.dev>
In-Reply-To: <370453@nixpkgs.nixlore.dev>
References: <370453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370453#issuecomment-2570233318
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is happening because I didn't pin a specific release of nodejs in the package definition [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs%2Fby-name%2Fda%2Fdashy-ui%2Fpackage.nix#L46). It should be a simple fix, I'll try to open a PR tomorrow.
