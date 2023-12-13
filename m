From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspipe: 2.10 -> 2.11
Date: Wed, 13 Dec 2023 22:59:26 +0000
Message-ID: <274032.r1780626859@nixpkgs.nixlore.dev>
In-Reply-To: <274032@nixpkgs.nixlore.dev>
References: <274032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274032#pullrequestreview-1780626859
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 274032` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  4 packages built:

- lesspipe
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references

lgtm. The don't seem to be breaking changes, should we apply backport label?

Reviewed-by: katexochen <katexochen@users.noreply.github.com>
