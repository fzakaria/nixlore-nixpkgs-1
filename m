From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ollama: 0.1.24 -> 0.1.26
Date: Mon, 26 Feb 2024 22:34:43 +0000
Message-ID: <290363.c1965446672@nixpkgs.nixlore.dev>
In-Reply-To: <290363@nixpkgs.nixlore.dev>
References: <290363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290363#issuecomment-1965446672
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mevatron just so you know, the new service (once it gets into nixos-unstable) should be set like this:
``` nix
services.ollama.enable = true;
services.ollama.acceleration = "cuda";
```
It'll automatically use `config.hardware.nvidia.package`.
