From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etlegacy: refactor
Date: Wed, 03 Apr 2024 23:18:00 +0000
Message-ID: <296713.rc1550637057@nixpkgs.nixlore.dev>
In-Reply-To: <296713.rc1549804450@nixpkgs.nixlore.dev>
References: <296713@nixpkgs.nixlore.dev> <296713.rc1549804450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296713#discussion_r1550637057
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etlegacy-base/package.nix b/pkgs/by-name/et/etlegacy-base/package.nix

Maybe I'll be less passive. :) I think you should change this to `-uwnrapped` since it matches what other packages do when they have a separate wrapper package.
