From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lnav: add prql support
Date: Tue, 10 Dec 2024 19:08:11 +0000
Message-ID: <349284.c2532644863@nixpkgs.nixlore.dev>
In-Reply-To: <349284@nixpkgs.nixlore.dev>
References: <349284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349284#issuecomment-2532644863
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @ofalvai!
I did run into another problem trying to cross-compile locally but I'm not confident in my ability to do that.
Used `nix-build -A pkgsCross.x86_64-darwin.lnav`
Got a `ld: symbol(s) not found for architecture arm64` for the rustc dep.
https://gist.github.com/pcasaretto/b8dfb811586ca03999964734cb300f3e
