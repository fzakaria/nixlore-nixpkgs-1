From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] gnomeExtensions.applications-menu: fix GMenu import
Date: Sun, 18 May 2025 22:03:17 +0000
Message-ID: <408196.r2849099815@nixpkgs.nixlore.dev>
In-Reply-To: <408196@nixpkgs.nixlore.dev>
References: <408196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408196#pullrequestreview-2849099815
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm the author of the original PR, but I just wanted to say that the jobs mentioned as failing in the original PR are now marked as succeeding in the latest evaluation of nixos:trunk-combined (https://hydra.nixos.org/build/298023283 and https://hydra.nixos.org/build/298023284) after this PR was merged.

As such, to make the same jobs pass in nixos:release-25.05 (https://hydra.nixos.org/build/297525106 and https://hydra.nixos.org/build/297525113), this should be merged.

Reviewed-by: limwa <limwa@users.noreply.github.com>
