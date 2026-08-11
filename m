From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: valgrind fails to build on macOS
Date: Tue, 11 Aug 2026 23:24:04 +0000
Message-ID: <394843.c5260010075@nixpkgs.nixlore.dev>
In-Reply-To: <394843@nixpkgs.nixlore.dev>
References: <394843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394843#issuecomment-5260010075
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you need help with this? I cannot use Devenv on my Mac because of the broken Valgrind 🤡 

@cachix

```nix
# devenv.nix
{
  pkgs,
  lib,
  config,
  ...
}:
{
  languages = {
    rust = {
      enable = true;
      channel = "stable";
    };
  };
}
```

Why does it pull `valgrind` no matter the particular input in `devenv.yaml`?
