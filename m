From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: improve EOL evaluation errors
Date: Tue, 10 Dec 2024 13:49:07 +0000
Message-ID: <363439.c2531688559@nixpkgs.nixlore.dev>
In-Reply-To: <363439@nixpkgs.nixlore.dev>
References: <363439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363439#issuecomment-2531688559
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do either of you (or anyone else) have any actual problems with this PR as it is?

I have a problem with the maintainers list, lack of url and homepage.
URL and homepage show on search.nixos.org so it's a nice to have and the maintainers should preserve the original maintainers in case the problem is with the wrapped package, not the wrapper imo.
The license field is also missing which prevents Hydra from caching the build results so it's important to have.
