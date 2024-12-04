From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_19: 19.1.4 -> 19.1.5
Date: Wed, 04 Dec 2024 15:36:26 +0000
Message-ID: <361678.c2517802441@nixpkgs.nixlore.dev>
In-Reply-To: <361678@nixpkgs.nixlore.dev>
References: <361678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361678#issuecomment-2517802441
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just saw from @paparodeo's comment that they fail to build here, and I checked that they are currently building on Hydra.

`emscriptenPackages.libxml2` and `emscriptenPackages.xmlmirror` don't build for me on master and have been broken the past few iterations of updating llvm-19 -- I can't find the hydra attribute

https://github.com/NixOS/nixpkgs/pull/352781#issuecomment-2457538871
https://github.com/NixOS/nixpkgs/pull/357453#issuecomment-2487585266

> If staging-next starts before this is merged, this will cause a staging-next mass rebuild when merged. Might be safer to send it through staging to avoid that.

was hoping this would be merged before the staging-next cycle but will do
