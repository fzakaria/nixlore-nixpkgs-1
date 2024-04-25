From: "juliusrickert" <juliusrickert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Merge_request:_vmagent_=E2=86=92_victoriametrics?=
Date: Thu, 25 Apr 2024 21:53:01 +0000
Message-ID: <306253.c2078236093@nixpkgs.nixlore.dev>
In-Reply-To: <306253@nixpkgs.nixlore.dev>
References: <306253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306253#issuecomment-2078236093
X-GitHub-Login: juliusrickert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Correct me if I'm wrong, but it seems as if vmagent could be useful without the whole victoriametrics package.

So could all of the other programs in the package. :D

If removal is not the best option, is there a way to provide all or some of the programs as individual packages without maintaining versions in [multiple](https://github.com/NixOS/nixpkgs/blob/6143fc5eeb9c4f00163267708e26191d1e918932/pkgs/servers/monitoring/vmagent/default.nix#L4) [places](https://github.com/NixOS/nixpkgs/blob/6143fc5eeb9c4f00163267708e26191d1e918932/pkgs/by-name/vi/victoriametrics/package.nix#L5)?
