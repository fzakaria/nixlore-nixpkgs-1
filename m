From: "gk5885" <gk5885@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bambu-studio: failed to install network library
Date: Fri, 25 Apr 2025 19:21:34 +0000
Message-ID: <391622.c2831245938@nixpkgs.nixlore.dev>
In-Reply-To: <391622@nixpkgs.nixlore.dev>
References: <391622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391622#issuecomment-2831245938
X-GitHub-Login: gk5885
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was experimenting with various ways to work around this issue until it's fixed and discovered that in the meantime, `nix run nixpkgs/573c650e8a14b2faa0041645ab18aed7e60f0c9a#bambu-studio` will launch the version that @taciturnaxolotl  mentioned directly from the CLI.  (Credit to https://www.nixhub.io/ for helping me find the magic reference there.)
