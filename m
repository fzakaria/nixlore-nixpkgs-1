From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing Tray: fails to open web ui in new tab or embedded into the app
Date: Wed, 22 May 2024 13:00:34 +0000
Message-ID: <313566.c2124742149@nixpkgs.nixlore.dev>
In-Reply-To: <313566@nixpkgs.nixlore.dev>
References: <313566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313566#issuecomment-2124742149
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey so I ran `git checkout 3eaeaeb6b1e0` on the revision you reported in your `nix-info -m`, and I checked these part of the settings of syncthingtray:

![Screenshot from 2024-05-22 15-58-37](https://github.com/NixOS/nixpkgs/assets/10998835/245186d3-22f2-474d-a97a-62c60d6058f4)

And I didn't experience the issue. How are your settings in that section?
