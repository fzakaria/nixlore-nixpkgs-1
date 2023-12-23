From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.postgrest: 10.1.1 -> 12.0.2 and fix build
Date: Sat, 23 Dec 2023 09:03:47 +0000
Message-ID: <275614.c1868247044@nixpkgs.nixlore.dev>
In-Reply-To: <275614@nixpkgs.nixlore.dev>
References: <275614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275614#issuecomment-1868247044
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the nixos test is overkill; I noticed that postgrest has some Nix infrastructure so maybe we can override our checkPhase to call something from https://github.com/PostgREST/postgrest/tree/main/nix#testing ?
