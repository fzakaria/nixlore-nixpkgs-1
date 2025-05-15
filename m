From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.asyncpraw: init at 7.8.1
Date: Thu, 15 May 2025 21:24:46 +0000
Message-ID: <403929.c2885087453@nixpkgs.nixlore.dev>
In-Reply-To: <403929@nixpkgs.nixlore.dev>
References: <403929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403929#issuecomment-2885087453
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amadejkastelic you can build a python derivation that contains the package using `nix-build -A python313Packages.asyncpraw.passthru` :upside_down_face:
