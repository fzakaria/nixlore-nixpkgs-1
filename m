From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cope: init at 0-unstable-2024-03-27
Date: Thu, 18 Apr 2024 03:38:33 +0000
Message-ID: <304918.c2062931947@nixpkgs.nixlore.dev>
In-Reply-To: <304918@nixpkgs.nixlore.dev>
References: <304918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304918#issuecomment-2062931947
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me adding colour makes for a better terminal experience. I can instantly tell I have disk that's almost full or a packet that's lost by seeing something highlighted in yellow or red.

Couldn't you just add cope to your own Flake or config?

As stated in https://github.com/NixOS/nixpkgs/pull/303596:

> `cope` upstream is a bunch of wrapper script, which require the same named binary to exist somewhere else in `PATH`.
> 
> This design barely works with nixpkgs, and fixing this would probably require a good amount of patching. It is also unclear if the nearly 10 year old wrappers still work for the modern variants of the wrapped tools.

Considering @NobbZ's reasoning to the removal of `cope` originally is, it is very unlikely this PR will be merged. I personally would close it but I am leaving it to the discretion of NobbZ.
