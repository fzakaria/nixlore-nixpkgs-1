From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmt: adoption by the geospatial team
Date: Sat, 28 Sep 2024 09:40:59 +0000
Message-ID: <344941.c2380583711@nixpkgs.nixlore.dev>
In-Reply-To: <344941@nixpkgs.nixlore.dev>
References: <344941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344941#issuecomment-2380583711
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like we can remove it now:
https://github.com/NixOS/nixpkgs/blob/240ba84aa576c9b8c892051d5a7b1d0c898f5032/pkgs/development/python-modules/pygmt/default.nix#L70-L71

`python311Packages.pygmt` and `python312Packages.pygmt` is fine for me on darwin-x86_64.
