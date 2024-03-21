From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dt-schema: 2023.04 -> 2024.02
Date: Thu, 21 Mar 2024 07:59:07 +0000
Message-ID: <297448.c2011465834@nixpkgs.nixlore.dev>
In-Reply-To: <297448@nixpkgs.nixlore.dev>
References: <297448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297448#issuecomment-2011465834
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh, the package built without changing the hash and the patch. That particular package failed with infinite recursion. Updating the hash, I had to update the patch too and now that package runs without any recursion errors. 🎉

Cool! Since the Nix derivations are input addressed, it will happily use the old source already present on your machine if its hash didn't change and build new derivation with just a name/version change with it.
