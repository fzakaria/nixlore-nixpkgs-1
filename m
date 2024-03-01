From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Fri, 01 Mar 2024 19:08:00 +0000
Message-ID: <286522.c1973765922@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1973765922
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think plasma seems to hard resolve the `.../share` path to the one in the nix store. All desktop apps I've checked point to the same path in the nix store ( `/nix/store/fkx44c7ghr3v8jj3zwa33jgyn59r0g00-user-environment/share/applications` ). For some reason, this resolution seems to be cached somewhere. Not sure where yet, but I'll keep investigating.
