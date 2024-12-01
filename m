From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Sun, 01 Dec 2024 19:32:52 +0000
Message-ID: <351647.c2510220032@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-2510220032
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any bluetooth tablets support in driver? Or xppen doesn't support bt for linux, cuz my deco pro lw (gen 2) works only in wired mode.

@D3st0ny are you using NixOS with [Bluetooth enabled](https://nixos.wiki/wiki/Bluetooth) and do other other softwares work with Bluetooth? If so, try this PR again, I added some related dependencies (not sure if they are being picked up at all or if I did it correctly, I don't know much about it).


> My standard Deco LW works fine wireless and wired with the provided dongle

@damiankorcz does Bluetooth work for you with this PR on NixOS?
