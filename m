From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.evdi: 1.14.1 -> 1.14.1-unstable-2024-01-30
Date: Thu, 01 Feb 2024 06:07:26 +0000
Message-ID: <279565.c1920578853@nixpkgs.nixlore.dev>
In-Reply-To: <279565@nixpkgs.nixlore.dev>
References: <279565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279565#issuecomment-1920578853
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will test this with a displaylink dock tomorrow.

```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/279565

3 packages failed to build:
linuxKernel.packages.linux_4_19_hardened.evdi linuxKernel.packages.linux_5_10_hardened.evdi linuxKernel.packages.linux_5_4_hardened.evdi
```

These broken versions are already broken on master: https://hydra.nixos.org/build/247989246
