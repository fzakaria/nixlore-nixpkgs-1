From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add styleguide on use of `with` to CONTRIBUTING.md
Date: Thu, 07 Aug 2025 09:28:17 +0000
Message-ID: <294383.r3096232107@nixpkgs.nixlore.dev>
In-Reply-To: <294383@nixpkgs.nixlore.dev>
References: <294383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294383#pullrequestreview-3096232107
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say it would be better to try to put these into exact rules and encode them, for example via nixpkgs-vet. Could be a ratchet check first and later a full check.

cc @NixOS/nixpkgs-vet
