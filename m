From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: OpenSUSE patched KDE Firefox
Date: Wed, 01 Nov 2023 18:48:15 +0000
Message-ID: <264491.c1789476105@nixpkgs.nixlore.dev>
In-Reply-To: <264491@nixpkgs.nixlore.dev>
References: <264491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264491#issuecomment-1789476105
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are correct. If someone wants to track the proposal to make this the default in KDE:  https://github.com/NixOS/nixpkgs/issues/264806

If someone likes to enable this

```nix
  programs.firefox = {
    enable = true;
    preferences = {
      "widget.use-xdg-desktop-portal.file-picker" = 1;
    };
  };
```

 
I think we can close this, at least according to me. 

Any objections?
