From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: compile r-torch from source
Date: Fri, 04 Oct 2024 06:41:58 +0000
Message-ID: <344593.c2392938528@nixpkgs.nixlore.dev>
In-Reply-To: <344593@nixpkgs.nixlore.dev>
References: <344593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344593#issuecomment-2392938528
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not run correctly, `r-torch` asks to download the binaries. I suspect `liblantern` is not being copied to the nix store, and maybe an environmental variable needs to be set to point to the compiled binaries.
