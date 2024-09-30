From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: 3.8.1 -> 3.8.2
Date: Mon, 30 Sep 2024 17:20:11 +0000
Message-ID: <345551.r2338183484@nixpkgs.nixlore.dev>
In-Reply-To: <345551@nixpkgs.nixlore.dev>
References: <345551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345551#pullrequestreview-2338183484
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please also update the darwin artifact's hash.

`nix-build -A pkgsCross.x86_64-darwin.spotube.src --check`
(remove `--check` if it gives an error)
