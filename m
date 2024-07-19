From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.copilot: fix dependencies
Date: Fri, 19 Jul 2024 11:14:14 +0000
Message-ID: <328400.r2187973036@nixpkgs.nixlore.dev>
In-Reply-To: <328400@nixpkgs.nixlore.dev>
References: <328400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328400#pullrequestreview-2187973036
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These elisp dependencies are indeed needed for compilation.  You can see errors about missing files in the build log.  Even though the whole nix build still succeeds, `*.elc` and `.eln` files are missing.
