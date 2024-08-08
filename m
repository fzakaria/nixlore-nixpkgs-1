From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.relaxBuildSystemRequiresHook: init
Date: Thu, 08 Aug 2024 11:55:48 +0000
Message-ID: <331315.c2275638299@nixpkgs.nixlore.dev>
In-Reply-To: <331315@nixpkgs.nixlore.dev>
References: <331315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331315#issuecomment-2275638299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `relaxBuildSystemRequiresHook` has the same function as `pythonRelaxDepsHook`, but it affects `build-system` instead of `dependencies`.

Do we actually care from where the dependency is? Can't we combine those by default?
