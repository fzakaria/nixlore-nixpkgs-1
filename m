From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvmi: 0.12.0 -> 0.14.0-unstable-2024-08-06, libkvmi: init at 1.1.0-unstable-2023-12-13
Date: Mon, 22 Jul 2024 06:10:36 +0000
Message-ID: <328873.c2242163270@nixpkgs.nixlore.dev>
In-Reply-To: <328873@nixpkgs.nixlore.dev>
References: <328873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328873#issuecomment-2242163270
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for working on this!

Two options:

The simple one would be, you add a patch (as first patch of the PR) removing me as maintainer (feel free to add my Signed-off-by) and add yourself. After that, do what you want :laughing: 

The not-so-simple one, if you don't want to take maintainership is: Split your `libvmi: 0.12.0 -> 0.14.0...` patch into three patches: One that moves the package to `pkgs/by-name`, one that formats it and one that updates it.
It is really hard to review the patchset this way, that's why I'd like to see this patch splitted.

Hope that helps! :wink:
