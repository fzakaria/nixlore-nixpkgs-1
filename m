From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: fix nixpkgs-manual not being built under `index.html`
Date: Sat, 17 May 2025 21:04:26 +0000
Message-ID: <400816.r2848397526@nixpkgs.nixlore.dev>
In-Reply-To: <400816@nixpkgs.nixlore.dev>
References: <400816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400816#pullrequestreview-2848397526
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Let's just change `mv` to `cp`. Not doing a backward compatible change will break building the manual on nixos.org (see https://github.com/NixOS/nixos-homepage/blob/main/flake.nix), or at least require intervention by maintainers and an extra conditional to check for that file's existence that will have to stay around for at least a release.
