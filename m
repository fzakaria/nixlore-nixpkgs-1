From: "asininemonkey" <asininemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terramate-bin: init at 0.8.3
Date: Mon, 04 Mar 2024 18:47:52 +0000
Message-ID: <293256.c1977236463@nixpkgs.nixlore.dev>
In-Reply-To: <293256@nixpkgs.nixlore.dev>
References: <293256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293256#issuecomment-1977236463
X-GitHub-Login: asininemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was my original goal but there seems to be an issue with v0.4.3+ releases that prevents a successful build via Nix.

From what I can make of the error it appears to be related to a test requiring network access denied by the Nix build sandbox.

I'm not familiar enough with Go or `buildGoModule` to resolve the issue hence giving users an option to choose a binary release (especially for those using something like `devbox` in CI/CD environments wanting to minimise runtimes).
