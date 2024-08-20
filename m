From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.menhir: enable override
Date: Tue, 20 Aug 2024 12:32:29 +0000
Message-ID: <331749.c2298746940@nixpkgs.nixlore.dev>
In-Reply-To: <331749@nixpkgs.nixlore.dev>
References: <331749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331749#issuecomment-2298746940
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl this is ready, updated to only keep the "allow version override of ocamlPackages.menhirLib" (for instance with dev versions) and avoid conflict with https://github.com/coq-community/coq-nix-toolbox/pull/249
