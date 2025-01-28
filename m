From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{systemd-boot,installer}: replace `substituteAll` with `replaceVarsWith`
Date: Tue, 28 Jan 2025 21:31:01 +0000
Message-ID: <377620.c2620096444@nixpkgs.nixlore.dev>
In-Reply-To: <377620@nixpkgs.nixlore.dev>
References: <377620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377620#issuecomment-2620096444
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review has covered the two patches in nixos/installer. Those in nixos/systemd-boot need to be manually tested, e.g. via `nix-build nixos/tests/systemd-boot.nix`. Found two left-overs and removed them.
