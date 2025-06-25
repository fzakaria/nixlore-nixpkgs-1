From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve error messages by removing `checkDependencyList` in `stdenv.mkDerivation`
Date: Wed, 25 Jun 2025 19:26:48 +0000
Message-ID: <293560.c3005900917@nixpkgs.nixlore.dev>
In-Reply-To: <293560@nixpkgs.nixlore.dev>
References: <293560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293560#issuecomment-3005900917
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, just hit this again today. This is a bad error message:

```
       error: Dependency is not of a valid type: element 10 of buildInputs for cabal2nix-cache
```

We should fix this, even if it makes it harder for Nix 2.3 users (!!!) to evaluate Nixpkgs revisions from 2025 (!!!!).
