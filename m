From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: cargo test is now called with the same environment variables as cargo build
Date: Fri, 11 Oct 2024 13:31:11 +0000
Message-ID: <298108.c2407423119@nixpkgs.nixlore.dev>
In-Reply-To: <298108@nixpkgs.nixlore.dev>
References: <298108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298108#issuecomment-2407423119
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alternatively, if it's just rustgm-cbindgen, we could unset that variable in that specific package (in a pre-test hook)

this would mean specifically that package would be built twice, but that's a lot better than double building every single package.

still probably better to just skip the check phase for it and notify upstream.
