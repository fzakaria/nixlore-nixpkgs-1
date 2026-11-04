From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: segfault on startup
Date: Wed, 04 Nov 2026 19:44:34 +0000
Message-ID: <333013.c6640385157@nixpkgs.nixlore.dev>
In-Reply-To: <333013@nixpkgs.nixlore.dev>
References: <333013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333013#issuecomment-6640385157
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a similar crash with `MANGOHUD=1` set and `mangohud` installed. I'm not sure it's related, but just in case this might help someone else, this worked without a crash for me:
```sh
MANGOHUD= nix run nixpkgs#kdePackages.kdenlive
```
