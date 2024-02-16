From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Fri, 16 Feb 2024 04:55:46 +0000
Message-ID: <289108.c1947758263@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1947758263
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's more than I can fit here in a reasonable time :)
Have a look at the descriptions of testers https://nixos.org/manual/nixpkgs/stable/#tester-nixosTest
And a few examples in `nixos/tests/...` (for example `mpd`) - those spawn a new vm with the service installed (ollama already has a service module available), so you can interact with the service in any way you want. That will get run automatically when the package is changed - you can catch any unexpected behaviour there.
