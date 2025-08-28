From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: refactor ffmpeg dependency as option to support more presets
Date: Thu, 28 Aug 2025 18:42:11 +0000
Message-ID: <407750.c3234564069@nixpkgs.nixlore.dev>
In-Reply-To: <407750@nixpkgs.nixlore.dev>
References: <407750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407750#issuecomment-3234564069
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this change in frigate is sufficient. PTAL.

https://github.com/NixOS/nixpkgs/issues/432298#issuecomment-3201325298

E.g. the following should just work:

```nix
services.frigate.settings.ffmpeg.path = pkgs.ffmpeg-full;
