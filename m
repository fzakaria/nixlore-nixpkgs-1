From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Wed, 04 Jun 2025 02:28:11 +0000
Message-ID: <413097.c2938111556@nixpkgs.nixlore.dev>
In-Reply-To: <413097@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#issuecomment-2938111556
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the script is mostly a wrapper anyway, we should be able to just use the nix file and put that into ci/eval/compare

I played around with a overcomplicated shebang, but I struggle to get `nix-instantiate` to output json and `nix eval` to accept cli inputs

Alternatively i could embed the nix code into the script with a heredoc?
