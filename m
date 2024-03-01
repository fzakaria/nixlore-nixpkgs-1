From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/php: remove the dev packages information when they are not needed
Date: Fri, 01 Mar 2024 10:43:49 +0000
Message-ID: <292508.c1972953499@nixpkgs.nixlore.dev>
In-Reply-To: <292508@nixpkgs.nixlore.dev>
References: <292508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292508#issuecomment-1972953499
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep I first thought we needed it but all the cases we currently have can be fixed by generating the lockfiles with PHP 8.1.

Closing in favor of #292513, #292511 and #292524

The less we play with the composer.json/composer.lock the better :)
