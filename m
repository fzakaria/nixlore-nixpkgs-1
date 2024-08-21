From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Wed, 21 Aug 2024 22:05:54 +0000
Message-ID: <317858.c2303087830@nixpkgs.nixlore.dev>
In-Reply-To: <317858@nixpkgs.nixlore.dev>
References: <317858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317858#issuecomment-2303087830
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jopejoe1 noticed that [`system.stateVersion` is occasionally set to versions earlier than it was introduced](https://github.com/NixOS/infra/blob/c8b2e1baf8a562bef4e103ba33ad28c5226e774b/build/haumea/default.nix#L52). The adjusted commit supports all versions from 13.10 on (as listed on https://channels.nixos.org/), but unfortunately the less regular minor version pattern make for a somewhat less compact check.
