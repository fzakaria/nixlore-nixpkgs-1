From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.systemtap: fix cross-build by depending on host Python
Date: Sun, 26 Nov 2023 15:34:39 +0000
Message-ID: <270165.c1826815051@nixpkgs.nixlore.dev>
In-Reply-To: <270165@nixpkgs.nixlore.dev>
References: <270165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270165#issuecomment-1826815051
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pkgsCross.aarch64-multiplatform.linuxPackages_latest.systemtap linuxPackages_latest.systemtap
