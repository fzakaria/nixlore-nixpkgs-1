From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypaper: 2.4 -> 2.5
Date: Mon, 10 Feb 2025 11:35:04 +0000
Message-ID: <380855.c2647726081@nixpkgs.nixlore.dev>
In-Reply-To: <380855@nixpkgs.nixlore.dev>
References: <380855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380855#issuecomment-2647726081
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can remove the `python3.pkgs.importlib-metadata` dependency, as noted in the release notes: https://github.com/anufrievroman/waypaper/releases/tag/2.5

Oh and you should rename the commit and pr to `waypaper: 2.4 -> 2.5`, as described here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions
