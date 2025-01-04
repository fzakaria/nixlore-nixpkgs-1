From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Sat, 04 Jan 2025 00:06:20 +0000
Message-ID: <370444.c2569950304@nixpkgs.nixlore.dev>
In-Reply-To: <370444@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#issuecomment-2569950304
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How this compares to sops-nix?

This enhances sops-nix, It is more of an upstream evolution of [agenix-rekey](https://github.com/oddlama/agenix-rekey).

The gist is: This supports declaring how to generate the secrets you store in sops-nix in nixpkgs in the service module.

I will add a declaration to a service soon, so it is easier to understand :)
