From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.systemdunitparser: init at 0.3
Date: Wed, 26 Feb 2025 19:46:58 +0000
Message-ID: <385337.r2645698245@nixpkgs.nixlore.dev>
In-Reply-To: <385337@nixpkgs.nixlore.dev>
References: <385337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385337#pullrequestreview-2645698245
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a python library, not an application. Please package it like a regular python module, for example see how this is packaged: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/accuweather/default.nix#L16
