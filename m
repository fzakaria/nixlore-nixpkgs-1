From: "hmanhng" <hmanhng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura: 0.5.2 -> 0.5.4
Date: Fri, 05 Jan 2024 23:11:28 +0000
Message-ID: <278352.c1879366882@nixpkgs.nixlore.dev>
In-Reply-To: <278352@nixpkgs.nixlore.dev>
References: <278352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278352#issuecomment-1879366882
X-GitHub-Login: hmanhng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fix for darwin build is here #275534

It has `tests` disabled by default for `darwin` [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/zathura/core/default.nix#L28), this is zathura's `tests` error with linux,maybe disable it temporarily.
