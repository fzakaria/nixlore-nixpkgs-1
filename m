From: "awarrenlove" <awarrenlove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.swoole: 5.0.3 -> 5.1.2
Date: Wed, 07 Feb 2024 15:20:23 +0000
Message-ID: <275176.c1932271817@nixpkgs.nixlore.dev>
In-Reply-To: <275176@nixpkgs.nixlore.dev>
References: <275176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275176#issuecomment-1932271817
X-GitHub-Login: awarrenlove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried changing the default PHP version to 8.3 at https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L17688 and removing the references to php81 and php82 starting at https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L17702 leaving only php83, just to see if there was some weird cross-talk between PHP version builds, and neither of those seemed to fix the issue.
