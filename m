From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: refactor ffmpeg dependency as option to support more presets
Date: Thu, 28 Aug 2025 22:54:17 +0000
Message-ID: <407750.c3235173725@nixpkgs.nixlore.dev>
In-Reply-To: <407750@nixpkgs.nixlore.dev>
References: <407750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407750#issuecomment-3235173725
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about putting the 

services.frigate.settings.ffmpeg.path

As the entry point to configure ffmpeg for the module?

I mean remove ffmpeg from service path completely and document 

services.frigate.settings.ffmpeg.path

So if one wants to customise it there is no surprise which setting to use since there is the only one
