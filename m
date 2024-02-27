From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama core dumps when attempting to run a model
Date: Tue, 27 Feb 2024 05:49:07 +0000
Message-ID: <278749.c1965834080@nixpkgs.nixlore.dev>
In-Reply-To: <278749@nixpkgs.nixlore.dev>
References: <278749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278749#issuecomment-1965834080
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of ollama in nixos-unstable has been updated, so you may not have this issue anymore. Could you please update your channels and check if you can still reproduce the bug?

I believe you could do that like this:
``` sh
sudo nix-channel --update nixos-unstable nixpkgs
sudo nixos-rebuild switch
```
