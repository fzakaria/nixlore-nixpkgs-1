From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim: enable autoconfigure by default
Date: Sun, 19 Jan 2025 15:04:01 +0000
Message-ID: <374653.c2600897475@nixpkgs.nixlore.dev>
In-Reply-To: <374653@nixpkgs.nixlore.dev>
References: <374653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374653#issuecomment-2600897475
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cool that CI runs neovim tests now. The failing one is broken on master too. 

> It would be great to also have this for buildVimPlugins too as it would allow us to stop patching/vendoring runtime dependencies manually.

Agreed. This would require some changes in the vim wrapper, hopefully before next release. 

Merging so we can deal with feedback early on in release cycle.
