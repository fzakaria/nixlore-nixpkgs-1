From: "DaKingof" <DaKingof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwig-studio: vulkan fails to create a GPU accelerated window surface (Solution: Don't use AMDVLK)
Date: Mon, 29 Jul 2024 18:43:36 +0000
Message-ID: <330577.c2256654619@nixpkgs.nixlore.dev>
In-Reply-To: <330577@nixpkgs.nixlore.dev>
References: <330577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330577#issuecomment-2256654619
X-GitHub-Login: DaKingof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if you do or not. Rocm for is needed for sure, but I was fiddling around until I got it to work and I landed on that those packages/settings so I didn't want to mess with it and break it. I'm sure I'll fiddle around with them again once some more dependable models are released that I can run. Currently none really work for my use cases so I sort of abandoned my projects for the moment.
