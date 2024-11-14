From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodePackages_latest.nodejs
Date: Thu, 14 Nov 2024 17:57:12 +0000
Message-ID: <355919.c2477070455@nixpkgs.nixlore.dev>
In-Reply-To: <355919@nixpkgs.nixlore.dev>
References: <355919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355919#issuecomment-2477070455
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it says on the output:

> For full logs, run 'nix log /nix/store/ahgdyngidcphsmb7zn5b1lny589pyjdc-nodejs-23.2.0.drv'.

From there, you can search for `not ok` (or for the test name, but I find `not ok` easier to remember).
