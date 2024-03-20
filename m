From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dt-schema: 2023.04 -> 2024.02
Date: Wed, 20 Mar 2024 13:50:15 +0000
Message-ID: <297448.r1948943014@nixpkgs.nixlore.dev>
In-Reply-To: <297448@nixpkgs.nixlore.dev>
References: <297448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297448#pullrequestreview-1948943014
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you also need to bump sha256 here (using `nix-prefetch-git https://github.com/devicetree-org/dt-schema/ --rev v2024.02`)
