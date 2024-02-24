From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Sat, 24 Feb 2024 18:27:10 +0000
Message-ID: <286522.c1962478695@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1962478695
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Baloo isn't being started with session. I see a user `plasma-baloorunner.service` started with session, but it doesn't show as indexing until I `balooctl6 enable` manually.
Also, cli commands aren't available in shell (may require adding `kdePackages.baloo` to systemPackage).
`balooctl` seems renamed to `balooctl6`, not sure if we want to add a symlink to the former?
