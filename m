From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptools, thrift: Fix setuptools to give thrift python 3.12 support
Date: Sat, 09 Nov 2024 14:58:27 +0000
Message-ID: <328415.c2466248328@nixpkgs.nixlore.dev>
In-Reply-To: <328415@nixpkgs.nixlore.dev>
References: <328415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328415#issuecomment-2466248328
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `distutils` instead of fiddling with setuptools.
