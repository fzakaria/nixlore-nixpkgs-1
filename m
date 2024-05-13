From: "ducc" <ducc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: harlequin
Date: Mon, 13 May 2024 12:01:58 +0000
Message-ID: <280605.c2107391151@nixpkgs.nixlore.dev>
In-Reply-To: <280605@nixpkgs.nixlore.dev>
References: <280605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280605#issuecomment-2107391151
X-GitHub-Login: ducc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get this running in the mean time you'll need `python3Packages.pyarrow` installed

```
> nix-shell -p pipx python3Packages.pyarrow

[nix-shell:~]$ pipx install harlequin
[nix-shell:~]$ ~/.local/bin/harlequin
```

Tested on NixOS 23.11
