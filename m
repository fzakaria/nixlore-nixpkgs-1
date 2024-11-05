From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {segger-jlink,nrfconnect,nrf-command-line-tools}: drop
Date: Tue, 05 Nov 2024 20:28:17 +0000
Message-ID: <353880.r2416608106@nixpkgs.nixlore.dev>
In-Reply-To: <353880@nixpkgs.nixlore.dev>
References: <353880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353880#pullrequestreview-2416608106
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Shipping 24.11 with *Qt 4* of all things would be terrible. As mentioned on Matrix, Nixpkgs should not be expected to maintain software from upstreams that are clearly uninterested in shipping an up-to-date product.

I do believe separating this into a third-party repository would not only be a net positive for NixOS, but also to users of this package, as the current UX requires you to allow unfree and insecure packages, which is not something direct consumers of Nixpkgs should need to do.

Reviewed-by: SigmaSquadron <SigmaSquadron@users.noreply.github.com>
