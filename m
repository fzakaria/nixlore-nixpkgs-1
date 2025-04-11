From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: the wrapper fails to build with `extraPrefsFiles` as a list of relative paths
Date: Fri, 11 Apr 2025 11:05:49 +0000
Message-ID: <397907.c2796588259@nixpkgs.nixlore.dev>
In-Reply-To: <397907@nixpkgs.nixlore.dev>
References: <397907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397907#issuecomment-2796588259
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use

```nix
  autoConfigFiles = [ "${pkgs.arkenfox-userjs}/user.cfg" ];
```

and it works.
