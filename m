From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/juicefs: init
Date: Sun, 01 Dec 2024 20:49:30 +0000
Message-ID: <355879.r2471498585@nixpkgs.nixlore.dev>
In-Reply-To: <355879@nixpkgs.nixlore.dev>
References: <355879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355879#pullrequestreview-2471498585
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for your contribution!

Maybe we could add a `cfg.meta.createLocally` where the module adds the necessary redis config to `service.redis`?

This should also definitely include a release note entry and a nixos test.
