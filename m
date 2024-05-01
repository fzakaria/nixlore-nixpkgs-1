From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: 2.12.4 -> 2.13.0
Date: Wed, 01 May 2024 16:10:10 +0000
Message-ID: <307020.c2088694350@nixpkgs.nixlore.dev>
In-Reply-To: <307020@nixpkgs.nixlore.dev>
References: <307020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307020#issuecomment-2088694350
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enabled local-ai locally via
```
  imports = [
    "${modulesPath}/../../pkgs/by-name/lo/local-ai/module.nix"
  ];

  services.local-ai.enable = true;
```
is this a conscious decision not to expose the module for now ? dont want to deal with the process or are you waiting for it to be better ? It could benefit from a freeformat `settings` now that localai config can live in a file.
