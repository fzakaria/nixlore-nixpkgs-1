From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: export minimum bash version for Nix
Date: Fri, 29 Mar 2024 17:20:12 +0000
Message-ID: <299490.r1969112439@nixpkgs.nixlore.dev>
In-Reply-To: <299490@nixpkgs.nixlore.dev>
References: <299490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299490#pullrequestreview-1969112439
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good!

Companion PR on the Nix side: https://github.com/NixOS/nix/pull/10359

For the sake of bikeshedding (mostly): Could/should this be exposed from the Nix language instead (`meta.minBashVersion` or something)? It would have the advantage of not polluting the scope even more than what we do.
