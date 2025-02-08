From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.pyannote-audio: 3.1.1 -> 3.1.2; python312Packages.gpytorch: 1.13 -> 1.14; python312Packages.botorch: 0.12.0 -> 0.13.0: python312Packages.optuna: 4.1.0 -> 4.2.0
Date: Sat, 08 Feb 2025 20:04:27 +0000
Message-ID: <380409.c2645923124@nixpkgs.nixlore.dev>
In-Reply-To: <380409@nixpkgs.nixlore.dev>
References: <380409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380409#issuecomment-2645923124
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, what a rabbit hole.

Looks like some darwin builds are failing due to sandboxing being enabled during remote builds.
