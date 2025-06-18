From: "nwayve" <nwayve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deno
Date: Wed, 18 Jun 2025 15:32:18 +0000
Message-ID: <417331.c2984708072@nixpkgs.nixlore.dev>
In-Reply-To: <417331@nixpkgs.nixlore.dev>
References: <417331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417331#issuecomment-2984708072
X-GitHub-Login: nwayve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this related to the unusually long buildPhase?  In a dev project's flake, I ran `nix flake update` and then `nix develop` and it just takes an insanely long time for the Deno buildPhase.  Example:

`[1/0/2 built, 0.0 MiB DL] building deno-2.3.5 (buildPhase):    Compiling darling_macro v0.20.10`

It sits there but is rotating through various "Compiling {x}".  I haven't even gotten to a failed test yet.  Been waiting for 20+ minutes for this buildPhase to complete (and it's still going).
