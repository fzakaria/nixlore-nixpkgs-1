From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: explicitly set commit hash to "Nixpkgs"
Date: Wed, 18 Jun 2025 18:55:05 +0000
Message-ID: <417830.c2985376071@nixpkgs.nixlore.dev>
In-Reply-To: <417830@nixpkgs.nixlore.dev>
References: <417830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417830#issuecomment-2985376071
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice idea, but I think this isn't possible even with a raw archive from github; `curl -fsSL https://github.com/apple/pkl/archive/master.tar.gz | git get-tar-commit-id` returns nothing...

I think it might be because you used an untagged release? https://github.com/YaLTeR/niri/archive/refs/tags/v25.05.1.tar.gz works for me for instance.
