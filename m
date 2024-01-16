From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp: 1.18.0 -> 1.19.0
Date: Tue, 16 Jan 2024 09:01:13 +0000
Message-ID: <281290.c1893320844@nixpkgs.nixlore.dev>
In-Reply-To: <281290@nixpkgs.nixlore.dev>
References: <281290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281290#issuecomment-1893320844
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl successfully tested on https://github.com/coq-community/coq-nix-toolbox/pull/195

Note that it is certainly unrelated but it seems smtcoq broke again, no idea whether it is "just" a cachix issue. BTW, not sure what's the point of keeping smtcoq only for Coq 8.13 (even opam has releases for 8.14, 8.15 and 8.16).
