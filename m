From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cryptpad: missing coreutils
Date: Tue, 20 May 2025 02:26:38 +0000
Message-ID: <408753.c2892725744@nixpkgs.nixlore.dev>
In-Reply-To: <408753@nixpkgs.nixlore.dev>
References: <408753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408753#issuecomment-2892725744
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed run script incorrectly assumes ln is available in path, that's an easy fix.

(OTOH I don't think it has anything to do with 24.11 or unstable, just your run environment is a bit different)

I've pushed a fix as part of https://github.com/NixOS/nixpkgs/pull/408928 -- feel free to try just the first commit if you don't want the upgrade.

(Frankly don't know about the sheets bug you described, update doesn't touch onlyoffice so that likely didn't change...)
