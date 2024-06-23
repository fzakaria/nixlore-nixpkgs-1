From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arkenfox-userjs: init at 126.1
Date: Sun, 23 Jun 2024 09:41:54 +0000
Message-ID: <319258.c2184921484@nixpkgs.nixlore.dev>
In-Reply-To: <319258@nixpkgs.nixlore.dev>
References: <319258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319258#issuecomment-2184921484
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> package = pkgs.firefox.overrides {
>   extraPrefsFiles = [ "${pkgs.arkenfox-userjs}/user.cfg" ];
> };
> ```

Hmm, this didn't really work for me (I was using `readFile` before, aka IFD), Firefox showed this when I started it.

![image](https://github.com/NixOS/nixpkgs/assets/68757440/ba03fc9f-f660-4098-9677-421e4029014e)

Here's my home-manager configuration: https://github.com/Guanran928/flake/blob/83bc00a358ef10a42e35ea838e75e9350a969514/home/applications/firefox/default.nix
and `$out/lib/firefox/mozilla.cfg`: https://pb.ny4.dev/T9ISdc.js

Can you reproduce this? Should I open another issue?

UPDATE: @linsui told me in matrix that I should use the .cfg file. I originally thought the `defaultPref` format was for LibreWolf.

(https://librewolf.net/docs/settings/#common-cfg-recipes)
