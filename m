From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia open driver: build fails, missing pkg-config
Date: Mon, 03 Feb 2025 08:18:35 +0000
Message-ID: <378971.c2630252220@nixpkgs.nixlore.dev>
In-Reply-To: <378971@nixpkgs.nixlore.dev>
References: <378971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378971#issuecomment-2630252220
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The revert is in [ff6efa6](https://github.com/NixOS/nixpkgs/commit/ff6efa6f16724fed790bdb0f6b935fb444ad3e7b) why? i dont see any explain on commit

The PR contains some text that is like: "did fix the build but program still crashes". That is the reverting pr https://github.com/NixOS/nixpkgs/pull/101017
