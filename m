From: "andrei-ng" <andrei-ng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.1.18 -> 0.3.0
Date: Fri, 05 Jul 2024 19:24:48 +0000
Message-ID: <323788.c2211319059@nixpkgs.nixlore.dev>
In-Reply-To: <323788@nixpkgs.nixlore.dev>
References: <323788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323788#issuecomment-2211319059
X-GitHub-Login: andrei-ng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ah, ok. Perhaps a solution would be to put `plotly` behind a (default on) feature flag, and here you can set default to false and enable the features you want? Is that something that can be done here?
> 
> That would be a very nice first step indeed. Having plotly would require us to patch the `plotly_kaleido` crate and allow for a `KALEIDO_PATH` to be provided by the user. We could then prepare a nix-friendly `kaleido` derivation and provide it to the build environment using this environment variable.
> 
> Would such a change be accepted into the crate @andrei-ng ?

Yes, feel free to make a proposal and PR. As long as it is seamless for plotly-rs users, all good from my side. Maybe have the env var  `KALEIDO_PATH` set to `~/.config/kaleido` as default and change it for other situations as needed. I am sure we can find a solution.
