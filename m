From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: pin to python 3.11
Date: Tue, 16 Jul 2024 05:22:11 +0000
Message-ID: <325726.c2230047793@nixpkgs.nixlore.dev>
In-Reply-To: <325726@nixpkgs.nixlore.dev>
References: <325726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325726#issuecomment-2230047793
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wentasah sadly I dont have flakes setup, thank your for your help though!

Non-Flakes equivalent would be `nix-build -A kicad-small channel:nixos-24.05 && ./result/bin/kicad`. (Or `nix-env -iA kicad-small -f channel:nixos-24.05` for installing to user profile.)
