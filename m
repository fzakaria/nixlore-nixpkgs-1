From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: 1.6.3 -> 1.6.5
Date: Tue, 25 Jun 2024 18:36:27 +0000
Message-ID: <322471.c2189703618@nixpkgs.nixlore.dev>
In-Reply-To: <322471@nixpkgs.nixlore.dev>
References: <322471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322471#issuecomment-2189703618
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two things to note:
1. Upstream builds using electron [30.1.2](https://github.com/electron/electron/releases/tag/v30.1.2), nixpkgs only offers 30.1.1, this could be updated.
2. The `.dmg` file did not feature the `-universal` suffix in this release.
