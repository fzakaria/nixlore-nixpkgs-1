From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgs.pulumi
Date: Thu, 02 Jan 2025 23:21:32 +0000
Message-ID: <351955.c2568512155@nixpkgs.nixlore.dev>
In-Reply-To: <351955@nixpkgs.nixlore.dev>
References: <351955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351955#issuecomment-2568512155
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I made #370417 which applies the workaround I mentioned. Sounds like the way I'm using pulumi is the "normal" way for now.

> pulumi-bin usually takes the upstream binaries and patch them, as opposed to building from source (pulumi)

This may not really be the place for this discussion, but I'm curious what difference this makes for the end-user? Why would I choose to install `pulumi-bin` over `pulumi`, especially considering that usually I'm not building it myself anyway but getting it from the hydra cache?
