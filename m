From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-cli: 4.7.0.2747 -> 6.2.1.4610
Date: Tue, 15 Oct 2024 00:23:44 +0000
Message-ID: <329764.c2412577724@nixpkgs.nixlore.dev>
In-Reply-To: <329764@nixpkgs.nixlore.dev>
References: <329764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329764#issuecomment-2412577724
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we'll just never get an `aarch64-darwin` OfBorg worker. We can merge without it since there's no `passthru.tests` for that platform and I've already built the package on an M2 Mac.

@SuperSandro2000 any concerns with that?
