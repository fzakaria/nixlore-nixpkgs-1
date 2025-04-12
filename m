From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotenberg doesn't utilize extraArgs
Date: Sat, 12 Apr 2025 13:17:26 +0000
Message-ID: <340447.c2798829206@nixpkgs.nixlore.dev>
In-Reply-To: <340447@nixpkgs.nixlore.dev>
References: <340447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340447#issuecomment-2798829206
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is there some way to easily fix that in my config while that is not merged?
I am trying something like this, but that doesn't work.

thanks!

```
  services.gotenberg = {
    enable = true;
    libreoffice.autoStart = true;
    extraArgs = [ "--api-bind-ip=127.0.0.1" ];
    args = config.services.gotenberg.args ++ config.services.gotenberg.extraArgs;
  };
```
