From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: 1.27.3 -> 1.27.5
Date: Mon, 22 Apr 2024 15:33:13 +0000
Message-ID: <306009.c2069914373@nixpkgs.nixlore.dev>
In-Reply-To: <306009@nixpkgs.nixlore.dev>
References: <306009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306009#issuecomment-2069914373
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The deps bundle doesn't appear to be reproducible

```
┃ error: hash mismatch in fixed-output derivation '/nix/store/pvi8ylsgjb0m95fzbj4qhr9ywlbmx3gg-envoy-…
┃          specified: sha256-4XJgPfNEPmbvAZMLlQcnIaoGzaFtyhsuEshdEjLh0OY=
┃             got:    sha256-K+XjoX4GXRpdHzJKhfgVL7nbihfc14HAI7H2irm224k=
```
