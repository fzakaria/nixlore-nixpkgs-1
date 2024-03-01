From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] projecthelper: init at 0.5.1
Date: Fri, 01 Mar 2024 21:33:12 +0000
Message-ID: <292183.c1973952962@nixpkgs.nixlore.dev>
In-Reply-To: <292183@nixpkgs.nixlore.dev>
References: <292183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292183#issuecomment-1973952962
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NoUseFreak yes, building from source is preferred for transparency and reproducibility.  as long as you have a free license users will be able to just download the binaries from the build cache anyways.

also, please add yourself as one of the maintainers for this package.

if you aren't already in `maintainer-list.nix`, it would most likely be easiest to open a separate PR adding yourself to that, otherwise you'll have to deal with advanced rebase commands to get the commit order right.
