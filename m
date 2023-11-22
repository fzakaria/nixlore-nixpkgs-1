From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dont hardcode FHS paths in `makeFontsConf`
Date: Wed, 22 Nov 2023 21:39:23 +0000
Message-ID: <269082.c1823542902@nixpkgs.nixlore.dev>
In-Reply-To: <269082@nixpkgs.nixlore.dev>
References: <269082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269082#issuecomment-1823542902
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> set them as default in fontDirectories in pkgs/top-level/../development/libraries/fontconfig/make-fonts-conf.nix instead

I like this idea, I'll propose a PR in the weekend (there are some subtleties about the ordering of system vs home vs XDG vs custom folders that I need to think about – we might need e.g. two parameters `fontDirectories` and `systemFontDirectories`). The challenge is not the PR, though, but the review... it will be a mass rebuild for sure.
