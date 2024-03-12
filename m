From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to a different default builder language
Date: Tue, 12 Mar 2024 14:48:57 +0000
Message-ID: <295040.c1991829595@nixpkgs.nixlore.dev>
In-Reply-To: <295040@nixpkgs.nixlore.dev>
References: <295040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295040#issuecomment-1991829595
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Being able to write a package's build script in a different language is great, but a lot less if you have to completely sidestep stdenv and all its machinery that are integral to Nixpkgs. It may never be *seamless*, but stdenv and hooks currently don't have any other option to interop than with Bash variables.

The builder language in _Nix_ is switchable. Making the builder language in Nixpkgs switchable means having composition primitives that aren't Bash strings. Even if basically all of Nixpkgs never stops using Bash, a language agnostic interface would still be fantastically useful.
