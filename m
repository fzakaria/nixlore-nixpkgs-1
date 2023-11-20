From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-land: init at 0.19.4
Date: Mon, 20 Nov 2023 15:55:06 +0000
Message-ID: <267725.c1819334211@nixpkgs.nixlore.dev>
In-Reply-To: <267725@nixpkgs.nixlore.dev>
References: <267725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267725#issuecomment-1819334211
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's okay to keep adding uses of the node2nix antipattern. This is a new package after all and not a conversion of an existing one to `buildNpmPackage`.
