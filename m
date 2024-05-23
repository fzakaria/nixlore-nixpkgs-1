From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.qgrid: fix python 3.12 compatibility
Date: Thu, 23 May 2024 15:36:38 +0000
Message-ID: <314010.c2127442544@nixpkgs.nixlore.dev>
In-Reply-To: <314010@nixpkgs.nixlore.dev>
References: <314010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314010#issuecomment-2127442544
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 314010` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.experiment-utilities
- python311Packages.experiment-utilities.dist
- python312Packages.experiment-utilities
- python312Packages.experiment-utilities.dist

  4 packages built:

- python311Packages.qgrid
- python311Packages.qgrid.dist
- python312Packages.qgrid
- python312Packages.qgrid.dist
