From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: siyuan missing fts5 module
Date: Wed, 31 Jul 2024 17:43:53 +0000
Message-ID: <331153.c2261038353@nixpkgs.nixlore.dev>
In-Reply-To: <331153@nixpkgs.nixlore.dev>
References: <331153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331153#issuecomment-2261038353
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue should have been fixed in https://github.com/NixOS/nixpkgs/pull/317802.

Please do check that your nixpkgs is up to date. AFAICT you're using `24.11-pre` but I think you should be using `nixpkgs-unstable` or `nixos-unstable` as your nixpkgs.
