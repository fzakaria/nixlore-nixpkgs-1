From: "Hubro" <Hubro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: bob (neovim)
Date: Thu, 04 Jan 2024 08:57:49 +0000
Message-ID: <271480.c1876730989@nixpkgs.nixlore.dev>
In-Reply-To: <271480@nixpkgs.nixlore.dev>
References: <271480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271480#issuecomment-1876730989
X-GitHub-Login: Hubro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the package defined in [#271480 (comment)](https://github.com/NixOS/nixpkgs/issues/271480#issuecomment-1873031070) works well enough (I am not sure how well flatpaks work on nixos), then we can add it to nixpkgs. I was afraid the resulting derivation would be tough but that looks reasonable.

Somehow it works perfectly, though I have no clue how or why. Bob works by downloading and extracting precompiled appimages, which didn't work by default when I tested it. The version packaged by @tirimia works perfectly though, somehow.

:confused: :question:
