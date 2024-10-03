From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.nbd: init at 1.20.2
Date: Thu, 03 Oct 2024 11:37:26 +0000
Message-ID: <345908.c2391200772@nixpkgs.nixlore.dev>
In-Reply-To: <345908@nixpkgs.nixlore.dev>
References: <345908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345908#issuecomment-2391200772
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consistency with other packages, mostly. I haven't seen a library function just called before the actual derivation function like that; usually it's an assert that precedes derivation calls for handling... assertions.
Also, wouldn't the && operator fail if we aren't building OCaml? The logical implication seems to make more sense here IMO.
