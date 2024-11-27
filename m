From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.spsdk: 2.2.1 -> 2.4.0
Date: Wed, 27 Nov 2024 07:35:57 +0000
Message-ID: <359513.c2503120082@nixpkgs.nixlore.dev>
In-Reply-To: <359513@nixpkgs.nixlore.dev>
References: <359513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359513#issuecomment-2503120082
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@otavio I wanted to use `pkgs.uuu` to get `libuuu`. Unfortunately, it does not provide it currently.
In the end, I used the pypi package for `libuuu` that ships a pre-built version of the library.
The issue is that it does not provide builds for `aarch64-linux` and `x86_64-darwin`. I marked those platforms as unsupported (`meta.badPlatforms`).
