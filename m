From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable: missing map view
Date: Mon, 28 Apr 2025 15:52:56 +0000
Message-ID: <402543.c2835716860@nixpkgs.nixlore.dev>
In-Reply-To: <402543@nixpkgs.nixlore.dev>
References: <402543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402543#issuecomment-2835716860
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed, building `2ddb856be5f6e35594f9c38e088e5ee559ca59d7` the maps module is there, but building `3dc2ac8b8399302d56958447ea4f20e1e1f0072e` or newer, the maps module isn't there @LordGrimmauld and @fabianhjr 

So `libsoup_2_4` is needed in order to build the map modules. I've inquired with the darktable team why cmake doesn't complain when its missing.
