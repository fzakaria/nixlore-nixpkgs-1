From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Thu, 30 Jul 2026 23:43:35 +0000
Message-ID: <420575.c5137419946@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#issuecomment-5137419946
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> under a new `nixMeta` field in the derivation.

I'm not sure if I caught up with all of the conversation, but what is the next step that we plan to take for the Nix-level "hash-modulo/sidecar" solution later? Is there any risk of `nixMeta` becoming another `disallowedReferences`-like impasse?[^1] It's already a concern that exposing `mainProgram` to `derivation` might have been a net-negative.[^2] 

> I agree it's better to deliver a solution that works, and this approach supports that.

Is this indeed urgent?

[^1]: https://github.com/NixOS/nixpkgs/pull/211783
[^2]: https://github.com/NixOS/nixpkgs/pull/412768#issuecomment-3148779355
