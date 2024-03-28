From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Always use `lazyAttrsOf`? Rename `attrsOf` to `strictAttrsOf`?
Date: Thu, 28 Mar 2024 19:57:50 +0000
Message-ID: <295419.c2026005123@nixpkgs.nixlore.dev>
In-Reply-To: <295419@nixpkgs.nixlore.dev>
References: <295419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295419#issuecomment-2026005123
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Naively switching it runs into many issues, and a deprecation cycle would be disproportionally disruptive.

Perhaps a better path is to do a soft deprecation (no warnings, like `attrs`) and give `lazyAttrsOf` a nicer name, such as **`dictOf`**, indicating not just the value type, but also its [role](https://nixos.org/manual/nix/stable/contributing/cli-guideline#returning-future-proof-json).
