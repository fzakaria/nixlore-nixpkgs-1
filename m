From: "batonac" <batonac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: Icon does not display correctly in KDE taskbar/menu
Date: Thu, 22 May 2025 21:35:54 +0000
Message-ID: <409406.c2902627205@nixpkgs.nixlore.dev>
In-Reply-To: <409406@nixpkgs.nixlore.dev>
References: <409406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409406#issuecomment-2902627205
X-GitHub-Login: batonac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed!
```sh
[~]$ find . -name beepertexts.desktop
./.local/share/applications/beepertexts.desktop

[~]$ cat ./.local/share/applications/beepertexts.desktop
[Desktop Entry]
Name=Beeper
Exec=beeper %u
Type=Application
Terminal=false
Comment=The ultimate messaging app
Categories=Network;Chat;
MimeType=x-scheme-handler/beeper;

[~]$ rm ./.local/share/applications/beepertexts.desktop
```

![Image](https://github.com/user-attachments/assets/6f1cc7e4-4c69-409a-b03f-465451233440)
