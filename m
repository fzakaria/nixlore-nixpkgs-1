From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixOS KDE plasma emojis missing in notifications
Date: Sat, 22 Jun 2024 20:47:35 +0000
Message-ID: <321826.c2184185502@nixpkgs.nixlore.dev>
In-Reply-To: <321826@nixpkgs.nixlore.dev>
References: <321826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321826#issuecomment-2184185502
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxalica, using:
```nix
    environment.systemPackages = with pkgs; [
      noto-fonts-color-emoji
    ];

    fonts.packages = with pkgs; [
      noto-fonts-color-emoji
    ];
```
didn't help

according to [here](https://superuser.com/a/1800211) its a [Qt bug](https://bugreports.qt.io/browse/QTBUG-80434), so either nixOS waits for that to get fixed or patches it in the meantime, I believe
