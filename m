From: "landam" <landam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grass: drop obsolete configure option
Date: Wed, 21 Feb 2024 16:51:44 +0000
Message-ID: <289948.c1957281124@nixpkgs.nixlore.dev>
In-Reply-To: <289948@nixpkgs.nixlore.dev>
References: <289948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289948#issuecomment-1957281124
X-GitHub-Login: landam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As one of GRASS devs I can approve this PR. The `--with-wxwidgets` configure option was removed in GRASS GIS version 8.3.0, see https://github.com/OSGeo/grass/pull/2593
