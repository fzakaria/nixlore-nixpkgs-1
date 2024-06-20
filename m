From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: floorp-unwrapped
Date: Thu, 20 Jun 2024 16:16:31 +0000
Message-ID: <321244.c2181076563@nixpkgs.nixlore.dev>
In-Reply-To: <321244@nixpkgs.nixlore.dev>
References: <321244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321244#issuecomment-2181076563
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should have been fixed with https://github.com/NixOS/nixpkgs/pull/320114
Built fine on hydra:
https://hydra.nixos.org/build/263542576
And fix should be in `nixos-unstable`:
https://nixpk.gs/pr-tracker.html?pr=320114
