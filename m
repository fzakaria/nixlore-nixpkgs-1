From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Ogen package
Date: Tue, 26 Mar 2024 17:27:21 +0000
Message-ID: <299164.r1961174865@nixpkgs.nixlore.dev>
In-Reply-To: <299164@nixpkgs.nixlore.dev>
References: <299164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299164#pullrequestreview-1961174865
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The package should be placed in `pkgs/by-name/og/ogen`, see [quick start](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package). At the moment it won’t even attempt to build since there’s no entry in `all-packages.nix`.

There should also be a maintainer.

The commit and pull request title should be: `ogen: init at 1.0.0`, see [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).
