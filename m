From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ia-writer-quattro: init at unstable-2023-06-16
Date: Mon, 20 Nov 2023 06:51:45 +0000
Message-ID: <268647.r1739062786@nixpkgs.nixlore.dev>
In-Reply-To: <268647@nixpkgs.nixlore.dev>
References: <268647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268647#pullrequestreview-1739062786
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey, thanks for your contribution. Currently,  your package isn't referenced anywhere and thus won't be build. Please add it in `pkgs/top-level/all-packages.nix` or, even better, to `pkgs/by-name`. You can find additional explanation in the Readme of that directory.

Also, please use the package name (`pname`) in the commit message.
