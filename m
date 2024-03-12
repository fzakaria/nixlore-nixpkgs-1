From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve error messages by removing `checkDependencyList` in `stdenv.mkDerivation`
Date: Tue, 12 Mar 2024 01:27:24 +0000
Message-ID: <293560.c1989740273@nixpkgs.nixlore.dev>
In-Reply-To: <293560@nixpkgs.nixlore.dev>
References: <293560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293560#issuecomment-1989740273
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil Looks OK:

```
error: while evaluating the attribute 'buildInputs' of the derivation 'my-derivation' at /Users/wiggles/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:347:7:
cannot coerce a function to a string, at /Users/wiggles/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:347:7
```
