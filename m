From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana: fix build failure on darwin
Date: Tue, 26 Mar 2024 11:18:15 +0000
Message-ID: <297968.r1960064376@nixpkgs.nixlore.dev>
In-Reply-To: <297968@nixpkgs.nixlore.dev>
References: <297968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297968#pullrequestreview-1960064376
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think `meta.platforms` should be restricted to `x86_64-{darwin,linux}`, `aarch64-{darwin,linux}`.

After that this is good to go, thanks!
