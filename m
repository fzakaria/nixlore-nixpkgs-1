From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] `buildFHSEnv`-based derivations in nixpkgs often omit `version`
Date: Thu, 28 Nov 2024 21:17:32 +0000
Message-ID: <336576.c2506764699@nixpkgs.nixlore.dev>
In-Reply-To: <336576@nixpkgs.nixlore.dev>
References: <336576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336576#issuecomment-2506764699
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am going to start a list of what I expect to be skip: (I will add more when i find them)
- `./pkgs/tools/package-management/appimage-run/default.nix`
- `./pkgs/test/buildFHSEnv/default.nix`
- `./pkgs/games/steam/fhsenv.nix`
