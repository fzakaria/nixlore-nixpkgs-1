From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Tue, 21 Jan 2025 14:54:57 +0000
Message-ID: <374647.c2604956988@nixpkgs.nixlore.dev>
In-Reply-To: <374647@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#issuecomment-2604956988
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We refer to these component as the "portal" and the "control plane (api)". Those are also the terms we use in our KB: [firezone.dev/kb/architecture/core-components](https://www.firezone.dev/kb/architecture/core-components)
>
> Might be worth sticking to the same terminology here :)

Sure, thanks for your feedback! Currently, I just named them after the component they build from the elixir folder. I probably need three separate packages, as each of them requires its own systemd service. I understand the more general concept of how firezone works but I'm not quite sure what each internal component _really_ does. I've opened a [discussion thread](https://discourse.firez.one/t/understanding-the-firezone-architecture-to-package-it-on-nixos/735) on your discourse forum so we can talk about all the details without cluttering this comment section with stuff unrelated to the Nix/NixOS packages and modules.
