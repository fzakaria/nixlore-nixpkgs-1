From: "imol-ai" <imol-ai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal desktop missing emojis...
Date: Mon, 03 Feb 2025 21:58:58 +0000
Message-ID: <364993.c2632189973@nixpkgs.nixlore.dev>
In-Reply-To: <364993@nixpkgs.nixlore.dev>
References: <364993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364993#issuecomment-2632189973
X-GitHub-Login: imol-ai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that fixing locales has also fixed emojis for me.

```nix
i18n = {
    defaultLocale = "de_DE.UTF-8";
    supportedLocales = [
      "C.UTF-8/UTF-8"
      "en_US.UTF-8/UTF-8"
      "de_DE.UTF-8/UTF-8"
    ];
    extraLocaleSettings = {
      LC_ADDRESS = "de_DE.UTF-8";
      LC_IDENTIFICATION = "de_DE.UTF-8";
      LC_MEASUREMENT = "de_DE.UTF-8";
      LC_MONETARY = "de_DE.UTF-8";
      LC_NAME = "de_DE.UTF-8";
      LC_NUMERIC = "de_DE.UTF-8";
      LC_PAPER = "de_DE.UTF-8";
      LC_TELEPHONE = "de_DE.UTF-8";
      LC_TIME = "de_DE.UTF-8";
    };
  };
```
