From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-{meta,signal,whatsapp}: build with goolm
Date: Wed, 28 Aug 2024 00:28:48 +0000
Message-ID: <337571.c2313822057@nixpkgs.nixlore.dev>
In-Reply-To: <337571@nixpkgs.nixlore.dev>
References: <337571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337571#issuecomment-2313822057
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, here we go. OfBorg and Hydra won't build these as-is, but I tested the builds with commands like

```
nix build --impure --expr 'let p = import ./. {}; in p.mautrix-whatsapp.override { withGoolm = true; }'
```

I intend to use these options for my self-hosted Beeper bridges, and I'll report any issues I run into.
