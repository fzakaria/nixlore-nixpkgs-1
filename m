From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openra depends on insecure dotnet-runtime-wrapped-6.0.36
Date: Thu, 25 Dec 2025 14:47:55 +0000
Message-ID: <360335.c3691508488@nixpkgs.nixlore.dev>
In-Reply-To: <360335@nixpkgs.nixlore.dev>
References: <360335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360335#issuecomment-3691508488
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@mdarocha](https://github.com/mdarocha) can you provide a sample to use bleed?

not sure what you mean. you should be able to run the `openraPackages.engines.bleed` package on latest nixpkgs, e.g.:
`nix run nixpkgs#openraPackages.engines.bleed`
