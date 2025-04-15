From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Tue, 15 Apr 2025 02:49:53 +0000
Message-ID: <369283.c2803615700@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2803615700
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh I did not think to look here, I made my own little library for building Typst packages a little bit ago https://github.com/RossSmyth/press
> 
> integrating into nixpkgs is much nicer though. The main difference is that my library allows to put packages into custom namespaces.

This is very nice! It would complete the support to build Typst documents (and can perhaps reuse infrastructures provided by this PR) in Nix :) This PR aims to provide a way to instantiate a Typst _environment_ that contains packages from Typst Universe --- meaning that to build a Typst document, you would still need to write the primitive `mkDerivation` and handle all the local Typst packages/fonts in `buildPhase` with Typst compiler you own.
