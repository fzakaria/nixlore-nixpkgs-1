From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: no option to build mpv with jack support?
Date: Tue, 06 Aug 2024 22:58:32 +0000
Message-ID: <332845.c2272298311@nixpkgs.nixlore.dev>
In-Reply-To: <332845@nixpkgs.nixlore.dev>
References: <332845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332845#issuecomment-2272298311
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
(pkgs.mpv.override { mpv = pkgs.mpv-unwrapped.override { jackaudioSupport = true; }; })
```

is one way to do it
