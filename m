From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix says to add the wrong package name to the allowUnfreePredicate list
Date: Fri, 01 Mar 2024 00:00:34 +0000
Message-ID: <290576.c1972174191@nixpkgs.nixlore.dev>
In-Reply-To: <290576@nixpkgs.nixlore.dev>
References: <290576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290576#issuecomment-1972174191
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

offending line is [pkgs/stdenv/generic/check-meta.nix:184](https://github.com/NixOS/nixpkgs/blob/bbabfca453cdf16844f3140766f6d678abbc853f/pkgs/stdenv/generic/check-meta.nix#L184)

i'm not sure if i want to fix this right now, i'm unsure if every package has pname set
