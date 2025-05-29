From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/terminfo:_ignore_packages_with_incompatib?= =?utf-8?q?le_platforms_in_all-te=E2=80=A6?=
Date: Thu, 29 May 2025 08:13:17 +0000
Message-ID: <411317.c2918661764@nixpkgs.nixlore.dev>
In-Reply-To: <411317@nixpkgs.nixlore.dev>
References: <411317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411317#issuecomment-2918661764
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

repushed and tested again, verified it actually passes some `terminfo`s through, used `pkgs.stdenv.hostPlatform`
