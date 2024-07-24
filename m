From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: fix build failure on aarch64-darwin
Date: Wed, 24 Jul 2024 14:54:13 +0000
Message-ID: <329204.c2248227647@nixpkgs.nixlore.dev>
In-Reply-To: <329204@nixpkgs.nixlore.dev>
References: <329204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329204#issuecomment-2248227647
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I thought maybe it had been exposed as a separate `-bin` package, but it looks like it just switches on availability of `pkgs.chromium` for platform.

I'd be happy to pull out the linux stuff from `binary.nix` if you think it should be removed.
