From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: useACMEHost support for kanidm service module
Date: Wed, 10 Jul 2024 22:17:42 +0000
Message-ID: <326206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326206
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `useACMEHost` interface is excellent and makes it very easy to plug-and-play the same cert into multiple different applications. Unfortunately, it seems to be missing from kanidm. Adding this feature would make it very easy to plug letsencrypt/certbot certs directly into `kanidm`, without having to come up with some non-standard systemd unit or activation script to do it manually.

Maintainers listed in relevant `.nix` files: @erictapen @Flakebi

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326206
