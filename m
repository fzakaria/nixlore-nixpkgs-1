From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hopengpg-tools: Unmark broken
Date: Tue, 19 Dec 2023 19:06:48 +0000
Message-ID: <275414.c1863328992@nixpkgs.nixlore.dev>
In-Reply-To: <275414@nixpkgs.nixlore.dev>
References: <275414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275414#issuecomment-1863328992
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting there. But you need to remove the broken flag by deleting the entry in broken.yaml and then run regenerate-hackage-packages.nix
