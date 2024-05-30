From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: search for fonts in NixOS-specific paths
Date: Thu, 30 May 2024 00:56:54 +0000
Message-ID: <315048.c2138480551@nixpkgs.nixlore.dev>
In-Reply-To: <315048@nixpkgs.nixlore.dev>
References: <315048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315048#issuecomment-2138480551
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  fonts.packages = with pkgs; [
    corefonts
    terminus_font
    dejavu_fonts
    source-code-pro
    source-sans-pro
    source-serif-pro
    lato
    liberastika
    paratype-pt-sans
    paratype-pt-mono
    paratype-pt-serif
    material-icons
    font-awesome
    roboto
    fira-mono
    fira-code
    iosevka-bin
    nur.repos.suhr.iosevka-term
    open-sans
  ];
```
