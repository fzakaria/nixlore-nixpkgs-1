From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Mon, 05 Feb 2024 07:15:15 +0000
Message-ID: <286134.c1926358158@nixpkgs.nixlore.dev>
In-Reply-To: <286134@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#issuecomment-1926358158
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I'd agree, we don't need a default `dotnetPackages` without the number 
- I'd still leave at least a top-level `dotnet-sdk`, since it may be useful for some ad-hoc usages (ie. with `nix run`)
- See https://learn.microsoft.com/en-us/dotnet/core/distribution-packaging - I don't think it's awkward, and the current layout aligns with what's recommended by Microsoft
