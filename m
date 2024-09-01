From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Color transformation language init
Date: Sun, 01 Sep 2024 00:24:34 +0000
Message-ID: <338697.rc1739938974@nixpkgs.nixlore.dev>
In-Reply-To: <338697.r2274158027@nixpkgs.nixlore.dev>
References: <338697@nixpkgs.nixlore.dev> <338697.r2274158027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338697#discussion_r1739938974
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/aces_container/default.nix b/pkgs/by-name/ac/aces_container/default.nix

These go under `package.nix` when in by-name, not `default.nix`, also let's stick to using dashes rather than underscores in the attribute name
