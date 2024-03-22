From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal.buildCrystalPackage: fix a precedence mistake that prevents overriding configure phase
Date: Fri, 22 Mar 2024 21:34:40 +0000
Message-ID: <297972.r1955834945@nixpkgs.nixlore.dev>
In-Reply-To: <297972@nixpkgs.nixlore.dev>
References: <297972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297972#pullrequestreview-1955834945
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Attribute selection](https://nixos.org/manual/nix/stable/language/operators) has the highest precedence, thanks for catching this!

Reviewed-by: eclairevoyant <eclairevoyant@users.noreply.github.com>
