From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] archivebox: 0.6.2 -> 0.7.1
Date: Thu, 28 Dec 2023 11:47:21 +0000
Message-ID: <276898.c1871091425@nixpkgs.nixlore.dev>
In-Reply-To: <276898@nixpkgs.nixlore.dev>
References: <276898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276898#issuecomment-1871091425
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does readability-extractor not appear in `node-packages.json`? Please redo using `buildNpmPackage` and `fetchYarnDeps`, respectively. See #229475.
