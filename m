From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Partially revert: "treewide: support NIX_SSL_CERT_FILE as an impureEnvVar"
Date: Sat, 26 Apr 2025 12:25:24 +0000
Message-ID: <401917.c2832110607@nixpkgs.nixlore.dev>
In-Reply-To: <401917@nixpkgs.nixlore.dev>
References: <401917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401917#issuecomment-2832110607
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm assuming you're setting that env-var on the daemon in some way.

I'm not changing the daemon's permanent config, I'm using the `configurable-impure-env` functionality which is experimental (or it was last time I looked).

I wrote https://github.com/timbertson/netproxrc for precisely this purpose, it sets `NIX_SSL_CERT_FILE` and a few other envvars to inject itself as an https proxy, there's more details in the README.
