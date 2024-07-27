From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cracklib: fix build on Darwin
Date: Sat, 27 Jul 2024 01:34:11 +0000
Message-ID: <330304.c2253697117@nixpkgs.nixlore.dev>
In-Reply-To: <330304@nixpkgs.nixlore.dev>
References: <330304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330304#issuecomment-2253697117
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* libpwquality appears to related to the distutils removal from Python 3.12.
* ocamlPackages.caqti-driver-mariadb fails to build due to missing `codesign`.
* snipe-it is because of libxml2 2.13 compatibility issues with PHP 8.1 modules.
