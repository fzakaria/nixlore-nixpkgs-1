From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: remove __attrsFailEvaluation
Date: Thu, 04 Jul 2024 16:07:29 +0000
Message-ID: <323860.c2209291101@nixpkgs.nixlore.dev>
In-Reply-To: <323860@nixpkgs.nixlore.dev>
References: <323860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323860#issuecomment-2209291101
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to follow up: `nix-instantiate --eval --system aarch64-darwin --strict --json pkgs/top-level/release-attrpaths-superset.nix -A names` completes without error on this branch.
