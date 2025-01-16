From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quarto on darwin is missing `bin/tools/` subdirectory and can't run Deno scripts
Date: Thu, 16 Jan 2025 11:03:53 +0000
Message-ID: <268427.c2595223000@nixpkgs.nixlore.dev>
In-Reply-To: <268427@nixpkgs.nixlore.dev>
References: <268427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268427#issuecomment-2595223000
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for hijacking this old issue, but today I also ran into a Pandoc issue and solved that using an override that removes `rm -r bin/tools ` from the `installPhase`. What is the rationale behind removing `bin/tools`?

The discussion about `bin/tools` is also related to https://github.com/NixOS/nixpkgs/issues/210826 and https://github.com/NixOS/nixpkgs/issues/256074

Thanks in advace.

I'm happy to make a PR that modifies the quarto `installPhase` accordingly, so that the `tools` stay included.
