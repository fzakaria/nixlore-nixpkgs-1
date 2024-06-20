From: "Diamondy4" <Diamondy4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: 26.1.3 -> 26.1.9
Date: Thu, 20 Jun 2024 20:02:46 +0000
Message-ID: <320861.rc1648068275@nixpkgs.nixlore.dev>
In-Reply-To: <320861.rc1645252003@nixpkgs.nixlore.dev>
References: <320861@nixpkgs.nixlore.dev> <320861.rc1645252003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320861#discussion_r1648068275
X-GitHub-Login: Diamondy4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/butler/package.nix b/pkgs/by-name/bu/butler/package.nix

I think it can be applied by `buildGoModule`'s `postPatch` stage. It has go deps already downloaded and can modify vendor folder (and src inside it).
