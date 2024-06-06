From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dfhack: 50.13-r1.1 -> 50.13-r3 (+ Darwin eval fix)
Date: Thu, 06 Jun 2024 21:15:50 +0000
Message-ID: <317116.c2153421271@nixpkgs.nixlore.dev>
In-Reply-To: <317116@nixpkgs.nixlore.dev>
References: <317116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317116#issuecomment-2153421271
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@numinit Ok, this time it built, and I attempted to run it and got this.  Not sure if its a mistake on my end though
```
❯ nix run "github:numinit/nixpkgs?ref=dwarf-fortress-darwin#dwarf-fortress" --impure
/------------------------------------------------------------------------------\
| Hello from the nixpkgs Dwarf Fortress wrapper!                               |
|                                                                              |
| Using the following Dwarf Fortress overlay directory as NIXPKGS_DF_HOME:     |
| /Users/fmoda3/.local/share/df_linux                                          |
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
/nix/store/8b6b938yk6k0ismh7c41c4nz11wsxrrd-dwarf-fortress-init: line 129: /Users/fmoda3/.local/share/df_linux/dwarfort.exe: No such file or directory
```
