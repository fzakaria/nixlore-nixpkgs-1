From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: init module
Date: Tue, 21 Jan 2025 03:18:28 +0000
Message-ID: <374070.r2563375588@nixpkgs.nixlore.dev>
In-Reply-To: <374070@nixpkgs.nixlore.dev>
References: <374070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374070#pullrequestreview-2563375588
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviewed on my phone, so kind of terse.

Can't `recyclarr` get away with running as a `DynamicUser=true` service? It shouldn't interact with many on-disk files unless I'm missing something?
