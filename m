From: "wuyoli" <wuyoli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: fix build by downgrading to python 3.12
Date: Thu, 03 Jul 2025 23:30:07 +0000
Message-ID: <422222.c3033938280@nixpkgs.nixlore.dev>
In-Reply-To: <422222@nixpkgs.nixlore.dev>
References: <422222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422222#issuecomment-3033938280
X-GitHub-Login: wuyoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails with a  lot of errors: https://cache.nixos.org/log/a5588hjkqyh8jzdrrdd9lhhfaza2px0s-paraview-5.13.2.drv
Upstream also uses Python 3.12 as you can see from the release names at  https://www.paraview.org/download/
