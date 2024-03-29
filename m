From: "zincentimeter" <zincentimeter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localectl list-locales has empty output
Date: Fri, 29 Mar 2024 05:05:14 +0000
Message-ID: <267101.c2026655429@nixpkgs.nixlore.dev>
In-Reply-To: <267101@nixpkgs.nixlore.dev>
References: <267101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267101#issuecomment-2026655429
X-GitHub-Login: zincentimeter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue. My locale definition is:

```nix
i18n.supportedLocales = [ "all" ];
```


My output of localectl:

```bash
$ localectl
System Locale: LANG=en_US.UTF-8
    VC Keymap: (unset)                
   X11 Layout: cn
    X11 Model: pc104
  X11 Options: terminate:ctrl_alt_bksp
```

My output of localectl list-locales is empty.

Info about my installation:

```bash
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05.20240327.2726f12`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/y45vqv6pa8bhgag1dw86rvi6rk55xhxn-source`
```
