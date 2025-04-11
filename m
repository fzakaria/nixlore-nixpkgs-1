From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant: support aqara as extraComponents
Date: Fri, 11 Apr 2025 09:56:59 +0000
Message-ID: <397903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397903
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

home-assistant use "aqara" cause error

```
    services.home-assistant.extraComponents = [
      "aqara"
    ];
```

> error: A definition for option `services.home-assistant.extraComponents."[definition 1-entry 5]"' is not of type `one of "3_day_blinds", "abode", "acaia", "accuweather" ...

This integrations is listed [here](https://www.home-assistant.io/integrations/aqara/)
Related nixpkgs code is [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/home-assistant/component-packages.nix)


```
$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                       127 ↵
- system: `"x86_64-linux"`
- host os: `Linux 6.14.0-zen1, NixOS, 25.05 (Warbler), 25.05.20250408.c8cd814`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.25.5`
- nixpkgs: `/nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/397903
