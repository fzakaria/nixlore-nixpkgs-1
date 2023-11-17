From: "davisrichard437" <davisrichard437@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] compfy: init at 1.7.0; picom-allusive: remove
Date: Fri, 17 Nov 2023 15:57:53 +0000
Message-ID: <268039.c1816681561@nixpkgs.nixlore.dev>
In-Reply-To: <268039@nixpkgs.nixlore.dev>
References: <268039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268039#issuecomment-1816681561
X-GitHub-Login: davisrichard437
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that there should be no reference to the removed package `picom-allusive` in `pkgs/top-level/all-packages.nix`, the alias with the `throw` directive should be in `pkgs/top-level/aliases.nix`. Otherwise, it builds just fine, binaries work, etc.
