From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.7.3 -> 3.8.0
Date: Wed, 29 Nov 2023 07:20:04 +0000
Message-ID: <267990.c1831344855@nixpkgs.nixlore.dev>
In-Reply-To: <267990@nixpkgs.nixlore.dev>
References: <267990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267990#issuecomment-1831344855
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Changes are good, I am trying to find some machine which can handle `nixpkgs-review` for this package (unsuccessfully so far).
> 
> Would it help to do some sort of sparse checkout?

The problem is not in the size of git repo. It is nix evaluation and in number of packages which depend on GDAL and needs to be built
