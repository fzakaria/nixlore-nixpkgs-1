From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modrinth-app: stuck compiling and build cache doesnt exist on hydra server
Date: Fri, 11 Dec 2026 15:45:58 +0000
Message-ID: <579149.c7625977288@nixpkgs.nixlore.dev>
In-Reply-To: <579149@nixpkgs.nixlore.dev>
References: <579149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579149#issuecomment-7625977288
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211154558.yS01WM9y6uKU1UZA2RxQT4BJsgkvDNRGC0nGCvI1jIs@z>

The Modrinth App [builds fine](https://hydra.nix-community.org/job/nixpkgs/unfree-redist/modrinth-app.x86_64-linux) on the Nix Community Hydra instance that builds unfree redistributable software (the app from the release-26.05 branch also builds fine on my device). If you don't want to compile it yourself / your device isn't powerful enough to do so, you can use those builds from the [Nix Community cache](https://nix-community.org/cache/). RFC 185 also wants to build those packages on our instance since we are allowed to redistribute them. There hasn't been much progress towards implementing it though, so this isn't happening any time soon.
