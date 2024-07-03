From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.1.18 -> 0.3.0
Date: Wed, 03 Jul 2024 14:14:15 +0000
Message-ID: <323788.c2206233176@nixpkgs.nixlore.dev>
In-Reply-To: <323788@nixpkgs.nixlore.dev>
References: <323788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323788#issuecomment-2206233176
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, ok. Perhaps a solution would be to put `plotly` behind a (default on) feature flag, and here you can set default to false and enable the features you want? Is that something that can be done here?

That would be a very nice first step indeed.
Having plotly would require us to patch the `plotly_kaleido` crate and allow for a `KALEIDO_PATH` to be provided by the user.
We could then prepare a nix-friendly `kaleido` derivation and provide it to the build environment using this environment variable.

Would such a change be accepted into the crate @andrei-ng ?
