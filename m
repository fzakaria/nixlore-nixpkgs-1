From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 4.13.0-3.24577.4 -> 4.13.0-3.25051.1
Date: Fri, 10 Jan 2025 09:35:34 +0000
Message-ID: <372476.c2582188933@nixpkgs.nixlore.dev>
In-Reply-To: <372476@nixpkgs.nixlore.dev>
References: <372476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372476#issuecomment-2582188933
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> The dependency is still there, just hidden in deps.json.

That does bother me, but since we have no mechanisms to currently detect whether a package is EOL or has a known vulnerability, it should be _fine_ (begrudgingly).

This is more an issue of the dotnet infra that should be solved at a higher level.
