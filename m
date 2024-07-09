From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pollymc-unwrapped: init at 8.0
Date: Tue, 09 Jul 2024 10:32:51 +0000
Message-ID: <325495.c2217281727@nixpkgs.nixlore.dev>
In-Reply-To: <325495@nixpkgs.nixlore.dev>
References: <325495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325495#issuecomment-2217281727
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

about reasons why this package named "unwrapped":
[here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pr/prismlauncher/package.nix) we can see how `prismlauncher` isn't seporate package with it's own `fetchFromGit`. as i've tested - this "package" can build wrapped version of **any** `MultiMC` fork. in case my `pollymc-unwrapped` get merged - i'll make wrapped version, just like `PrismLauncher` team did.
