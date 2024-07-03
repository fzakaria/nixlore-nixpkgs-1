From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodePackages.webtorrent-cli
Date: Wed, 03 Jul 2024 12:56:23 +0000
Message-ID: <321300.c2206015449@nixpkgs.nixlore.dev>
In-Reply-To: <321300@nixpkgs.nixlore.dev>
References: <321300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321300#issuecomment-2206015449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the package tries to download additional things while building. When providing a patch please consider converting the package to buildNpmPackage
