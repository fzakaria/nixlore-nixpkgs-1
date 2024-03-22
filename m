From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.rest-nvim: 0.2-1 -> 2.0.1-1
Date: Fri, 22 Mar 2024 17:43:36 +0000
Message-ID: <297505.c2015606173@nixpkgs.nixlore.dev>
In-Reply-To: <297505@nixpkgs.nixlore.dev>
References: <297505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297505#issuecomment-2015606173
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the vimPlugins.rest-nvim does a "flat" install of the lua package with some additionnal steps like generating the doc. The nix package doesn't contain the ftdetect directory because it is missing from the release rockspec (but exists in the scm one): https://luarocks.org/modules/NTBBloodbath/rest.nvim/2.0.1-1
I will warn the maintainer
