From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhubctl: fix darwin build
Date: Wed, 04 Dec 2024 05:32:26 +0000
Message-ID: <361491.r2477328516@nixpkgs.nixlore.dev>
In-Reply-To: <361491@nixpkgs.nixlore.dev>
References: <361491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361491#pullrequestreview-2477328516
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this, @carlossless. 
Just wanted to double check whether inclusion of the `which` package here is truly necessary as it is already included in the darwin stdenv (see [`pkgs/stdenv/darwin/default.nix:284`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/darwin/default.nix#L284)) or am I missing something?
