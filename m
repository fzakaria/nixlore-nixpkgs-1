From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] promtail: 3.5.1 -> 3.4.5
Date: Sat, 12 Jul 2025 00:57:59 +0000
Message-ID: <424473.c3064448593@nixpkgs.nixlore.dev>
In-Reply-To: <424473@nixpkgs.nixlore.dev>
References: <424473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424473#issuecomment-3064448593
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, this is once again a duplicate of the already open grafana-loki PR, it tries to downgrade version (which is why the tests are failing) and the *Lint / treefmt* CI check is failing because someone broke that on master.
