From: "rrvsh" <rrvsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nixos/librechat
Date: Thu, 29 May 2025 14:34:39 +0000
Message-ID: <352044.c2919600869@nixpkgs.nixlore.dev>
In-Reply-To: <352044@nixpkgs.nixlore.dev>
References: <352044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352044#issuecomment-2919600869
X-GitHub-Login: rrvsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently working on a `services.librechat` module. You can view it here: https://github.com/rrvsh/pantheon/blob/prime/modules/nixos/server/librechat/default.nix

Currently, it runs and is able to set the required environment variables that one should set for startup (mentioned [here](https://github.com/NixOS/nixpkgs/pull/393133#issuecomment-2765925001)). 

Before I make a PR, I'll make sure to add a settings option that declares the librechat.yaml.

@niklaskorz would love your input on this and if you are currently already working on it, do let me know so I won't impede on your incoming PR

PS. if anyone could link me a services module that declares a bunch of environment variables (as librechat needs) that would be great for reference :)
