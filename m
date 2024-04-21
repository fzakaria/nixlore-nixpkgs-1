From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.Rhisat2: fix build
Date: Sun, 21 Apr 2024 16:42:47 +0000
Message-ID: <302192.c2068130292@nixpkgs.nixlore.dev>
In-Reply-To: <302192@nixpkgs.nixlore.dev>
References: <302192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302192#issuecomment-2068130292
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > on `aarch64-darwin` i get
> 
> looks like rPackages.XML needs fixing

yeah that one would have quite a bit of impact for macOS builds, still a lot reverse depends to be expected. https://stat.ethz.ch/pipermail/r-package-devel/2024q1/010374.html
