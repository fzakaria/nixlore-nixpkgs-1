From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Mon, 24 Feb 2025 18:20:12 +0000
Message-ID: <384099.c2679296762@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2679296762
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you want to swap out the Nix implementation in your package set, you probably don't want to sign up to rebuild Chromium. 

Wait a minute, it doesn't do this. In that chain of derivations, there is at least one fixed-output derivation. Overriding `nix` therefore doesn't cause a rebuild of chromium.
