From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] coqPackages.coq-elpi: enable override of ocamlPackages.elpi
Date: Fri, 02 May 2025 18:27:56 +0000
Message-ID: <403040.c2847840714@nixpkgs.nixlore.dev>
In-Reply-To: <403040@nixpkgs.nixlore.dev>
References: <403040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403040#issuecomment-2847840714
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke nixfmt on release-24.11 and thus CI for every PR to this branch. Fixed in #403708.
