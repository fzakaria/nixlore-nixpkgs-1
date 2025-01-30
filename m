From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad-qt6: Qt6 version (with wayland per default)
Date: Thu, 30 Jan 2025 15:33:38 +0000
Message-ID: <360531.c2624826772@nixpkgs.nixlore.dev>
In-Reply-To: <360531@nixpkgs.nixlore.dev>
References: <360531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360531#issuecomment-2624826772
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should rebase to remove the reformats of all-packages.nix, while doing that I would say to refactor the PR to remove the whole qt6 version in separate file from history all together. I would have a separate commit for just the reformatting and have it be the first commit. Lastly only the first commit message matches the commit message guidelines by having the package name as the prefix.
