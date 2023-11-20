From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Mon, 20 Nov 2023 22:55:10 +0000
Message-ID: <268746.r1740826330@nixpkgs.nixlore.dev>
In-Reply-To: <268746@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#pullrequestreview-1740826330
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

https://github.com/NixOS/nixpkgs/blob/7ae483f8ddcbe85ff8ccc18edc54ec984cc8fbd4/pkgs/development/libraries/science/math/magma/generic.nix#L25
Above all, I don't think we should be building the rocm variant by default.
