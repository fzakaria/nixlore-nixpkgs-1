From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.radio-beam: Fix build
Date: Sun, 24 Mar 2024 11:49:47 +0000
Message-ID: <298610.c2016783166@nixpkgs.nixlore.dev>
In-Reply-To: <298610@nixpkgs.nixlore.dev>
References: <298610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298610#issuecomment-2016783166
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 298610` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python311Packages.glueviz
- python311Packages.glueviz.dist
- python311Packages.pvextractor
- python311Packages.pvextractor.dist
- python311Packages.spectral-cube
- python311Packages.spectral-cube.dist
- python312Packages.spectral-cube
- python312Packages.spectral-cube.dist

  4 packages built:

- python311Packages.radio-beam
- python311Packages.radio-beam.dist
- python312Packages.radio-beam
- python312Packages.radio-beam.dist
