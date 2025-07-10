From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mmengine: use setuptools._distutils instead of deprecated distutils
Date: Thu, 10 Jul 2025 12:48:55 +0000
Message-ID: <423183.c3057317291@nixpkgs.nixlore.dev>
In-Reply-To: <423183@nixpkgs.nixlore.dev>
References: <423183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423183#issuecomment-3057317291
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That distutils is also kinda deprecated, I think like the whole of distutils.
> 
> https://setuptools.pypa.io/en/latest/deprecated/distutils/index.html
> 
> Not sure if the distutils package is deprecated (probably, too) but it is probably easier to just plot that in because setuptools might eventually drop that vendored distutils, too.

Opened #424002.
