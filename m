From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpv: 0.37.0 -> 0.38.0
Date: Tue, 11 Jun 2024 11:41:41 +0000
Message-ID: <304349.c2160548740@nixpkgs.nixlore.dev>
In-Reply-To: <304349@nixpkgs.nixlore.dev>
References: <304349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304349#issuecomment-2160548740
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shouldn't there be an alias/redirection instead of hitting:
```
    error: attribute 'wrapMpv' missing
       at /nix/store/1jnssw33bwg5cywr9arnd4pg02pdx4l3-source/modules/programs/mpv.nix:59:5:
           58|   else
           59|     pkgs.wrapMpv pkgs.mpv-unwrapped { scripts = cfg.scripts; };
```
