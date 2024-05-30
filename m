From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update signal-desktop.nix to 7.11.0 from 7.8.0
Date: Thu, 30 May 2024 20:34:22 +0000
Message-ID: <315972.r2089321251@nixpkgs.nixlore.dev>
In-Reply-To: <315972@nixpkgs.nixlore.dev>
References: <315972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315972#pullrequestreview-2089321251
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the contribution! The way that nix works, you'll have to also update the hash accordingly. Additionally, the PR and commit message should follow the format in `CONTRIBUTING.md`, i.e. `signal-desktop: 7.9.0 -> 7.11.0`.

This PR (from our update bot) could be used as an example: https://github.com/NixOS/nixpkgs/pull/313971/files

To facilitate updates, we also have an update script, which you cna run from the root of your clone via `nix-shell maintainers/scripts/update.nix --argstr package signal-desktop`
