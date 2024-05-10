From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix `testers.hasPkgConfigModules` version check
Date: Fri, 10 May 2024 10:36:24 +0000
Message-ID: <310535.c2104374614@nixpkgs.nixlore.dev>
In-Reply-To: <310535@nixpkgs.nixlore.dev>
References: <310535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310535#issuecomment-2104374614
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/4f554f0ff09c4cd34ca201c759c29008d1010eac/pkgs/build-support/testers/hasPkgConfigModules/tester.nix#L58-L60

The `"$versionCheck" == false` check further down seems broken and might need some adjusting/removal as well.
