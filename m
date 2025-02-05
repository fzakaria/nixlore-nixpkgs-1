From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome: many apps don't react at ctrl+backspace
Date: Wed, 05 Feb 2025 09:44:24 +0000
Message-ID: <320799.c2636227582@nixpkgs.nixlore.dev>
In-Reply-To: <320799@nixpkgs.nixlore.dev>
References: <320799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320799#issuecomment-2636227582
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah ok! Then do you think it's worth opening a PR to change that default value?

FWIW this just works as of today:

```nix
{services.xserver.xkb.options = "";}
```
