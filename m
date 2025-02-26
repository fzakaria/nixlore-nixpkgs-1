From: "TakodaS" <TakodaS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/headscale: test dns records config
Date: Wed, 26 Feb 2025 18:32:47 +0000
Message-ID: <384749.c2685871533@nixpkgs.nixlore.dev>
In-Reply-To: <384749@nixpkgs.nixlore.dev>
References: <384749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384749#issuecomment-2685871533
X-GitHub-Login: TakodaS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm fine with adding to the test but let's not unnecessarily clutter `settings`. They already work today.

More validation of the headscale config can't be a bad thing. Since most of the headscale options are already exported, it seems strange not to add these.
