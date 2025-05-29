From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pleroma-migration references an uncaught dependency to hexdump
Date: Thu, 29 May 2025 12:42:43 +0000
Message-ID: <412070.c2919279575@nixpkgs.nixlore.dev>
In-Reply-To: <412070@nixpkgs.nixlore.dev>
References: <412070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412070#issuecomment-2919279575
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current workaround for anyone in a hurry:
```
  systemd.services."pleroma-migrations".path = with pkgs; [
    hexdump
  ];
```
