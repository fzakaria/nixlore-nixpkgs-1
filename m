From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: introduce settings and secrets
Date: Mon, 14 Jul 2025 14:42:38 +0000
Message-ID: <424594.c3069870516@nixpkgs.nixlore.dev>
In-Reply-To: <424594@nixpkgs.nixlore.dev>
References: <424594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424594#issuecomment-3069870516
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually let's rename one more option so that `secrets` is actually used in an integration test (namely `nixosTests.mastodon.remote-databases`).
