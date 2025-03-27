From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook: set cargo target linker via env
Date: Thu, 27 Mar 2025 08:18:50 +0000
Message-ID: <389204.c2757132809@nixpkgs.nixlore.dev>
In-Reply-To: <389204@nixpkgs.nixlore.dev>
References: <389204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389204#issuecomment-2757132809
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will I still be able to work around this?

That's a good point — @DavHau, it would be good to set the environment variables only if not already set.  Then it can easily be overridden by setting it for a specific derivation.

> Ideally nixpkgs should set the correct linker anyway, but the issue has been pretty dead.

I've responded to the issue. Hope that helps get the ball rolling.
