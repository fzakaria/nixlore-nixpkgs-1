From: "jdev082" <jdev082@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junest: fix --version flag
Date: Tue, 29 Oct 2024 21:09:57 +0000
Message-ID: <350561.c2445336515@nixpkgs.nixlore.dev>
In-Reply-To: <350561@nixpkgs.nixlore.dev>
References: <350561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350561#issuecomment-2445336515
X-GitHub-Login: jdev082
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be better to substitute https://github.com/fsquillace/junest/blob/0037f96e159a143e37db978e537e3fb362ba3a5b/bin/junest#L81 instead, since it's not a really good practice to add more nonstandard locations. Also `installPhase` lacks `preInstall` and `postInstall`.

I opted to replace the cat command entirely with the package version. I added both the preInstall and postInstall hooks (I'm assuming that's what you meant).
