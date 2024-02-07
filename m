From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild failure
Date: Wed, 07 Feb 2024 16:59:59 +0000
Message-ID: <286670.c1932487225@nixpkgs.nixlore.dev>
In-Reply-To: <286670@nixpkgs.nixlore.dev>
References: <286670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286670#issuecomment-1932487225
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sss123next You should post the relevant parts of your configuration.

```
   boot = {
    loader = {
    systemd-boot = {
    enable = true;
    configurationLimit = 5;
#        memtest86.enable = true;
};
efi.canTouchEfiVariables = true;
timeout = 10;
};
initrd = {
compressor = "xz";
};
consoleLogLevel = 5;
};
```
