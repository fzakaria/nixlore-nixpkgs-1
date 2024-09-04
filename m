From: "luiswirth" <luiswirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts broken for some applications
Date: Wed, 04 Sep 2024 11:06:13 +0000
Message-ID: <338933.c2328603746@nixpkgs.nixlore.dev>
In-Reply-To: <338933@nixpkgs.nixlore.dev>
References: <338933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338933#issuecomment-2328603746
X-GitHub-Login: luiswirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just broke my system...
Is there a workaround?
I tried adding this to my `configuration.nix`:
```nix
  environment.sessionVariables = {
    FONTCONFIG_FILE = "${pkgs.fontconfig.out}/etc/fonts/fonts.conf";
    FONTCONFIG_PATH = "${pkgs.fontconfig.out}/etc/fonts";
  };
```
but it doesn't help :(
