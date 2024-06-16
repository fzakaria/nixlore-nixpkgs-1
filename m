From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dfhack: 50.13-r1.1 -> 50.13-r3 (+ Darwin eval fix)
Date: Sun, 16 Jun 2024 03:39:33 +0000
Message-ID: <317116.c2171032228@nixpkgs.nixlore.dev>
In-Reply-To: <317116@nixpkgs.nixlore.dev>
References: <317116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317116#issuecomment-2171032228
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success it seems!
```console
❯ nix run "github:numinit/nixpkgs?ref=dwarf-fortress-darwin#dwarf-fortress" --impure
/------------------------------------------------------------------------------\
| Hello from the nixpkgs Dwarf Fortress wrapper!                               |
|                                                                              |
| Using the following Dwarf Fortress overlay directory as NIXPKGS_DF_HOME:     |
| /Users/fmoda3/.local/share/df_osx                                            |
|                                                                              |
| If you make any changes in it, don't forget to clean it when updating the    |
| game version! We detect changes if data directories are symbolic links.      |
|                                                                              |
| Even though we do our best on our own, this script may miss some. Submit a   |
| pull request if there are any that become a problem.                         |
|                                                                              |
| We started with the following nixpkgs launch options as NIXPKGS_DF_OPTS:     |
| debug=0,fmod=0                                                               |
|                                                                              |
| If you want to try fmod over SDL_mixer, set NIXPKGS_DF_OPTS=fmod.            |
\------------------------------------------------------------------------------/
Loading bindings from data/init/interface.txt
Resetting textures
```
https://github.com/NixOS/nixpkgs/assets/1746471/1ba324f7-2b17-4fb3-99c9-27f9220ca9cb
