From: "snaar" <snaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam, xivlauncher: Time in game for FFXIV (XIVLauncher) and FFXI (steam) is incorrectly reported
Date: Sun, 20 Oct 2024 20:43:16 +0000
Message-ID: <279893.c2425213386@nixpkgs.nixlore.dev>
In-Reply-To: <279893@nixpkgs.nixlore.dev>
References: <279893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279893#issuecomment-2425213386
X-GitHub-Login: snaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also confirming that this worked:
```
programs.steam.package = pkgs.steam.override {
    extraProfile = ''
      unset TZ
    '';
  };
```
