From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensta: init at 0-unstable-2025-04-24
Date: Fri, 25 Apr 2025 10:33:56 +0000
Message-ID: <401446.r2793618107@nixpkgs.nixlore.dev>
In-Reply-To: <401446@nixpkgs.nixlore.dev>
References: <401446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401446#pullrequestreview-2793618107
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for your contribution, @fayalalebrun.

I left a number of review comments.

In addition I suggest you change the title of your PR to match your second commit message: `opensta: init at 0-unstable-2025-04-24` to provide more information.

Although not strictly necessary, an [update script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates) can be really helpful as it enables semi‐automatic package updates.

In this case a `passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };` attribute might just work. I suggest you try it out and if that doesn’t work, there is `unstableGitUpdater`.
