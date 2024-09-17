From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.05] davinci-resolve: fix desktop item, fix mainProgram for studio variant
Date: Tue, 17 Sep 2024 21:40:31 +0000
Message-ID: <342620.c2356984282@nixpkgs.nixlore.dev>
In-Reply-To: <342620@nixpkgs.nixlore.dev>
References: <342620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342620#issuecomment-2356984282
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea looks good to me

```console
$ cat ./result/share/applications/davinci-resolve-studio.desktop
[Desktop Entry]
Categories=AudioVideo;AudioVideoEditing;Video;Graphics
Comment=Professional video editing, color, effects and audio post-processing
Exec=davinci-resolve-studio
GenericName=Video Editor
Icon=davinci-resolve-studio
Name=Davinci Resolve Studio
Type=Application
Version=1.4

$ find ./result/share/icons                                     
./result/share/icons
./result/share/icons/hicolor
./result/share/icons/hicolor/128x128
./result/share/icons/hicolor/128x128/apps
./result/share/icons/hicolor/128x128/apps/davinci-resolve-studio.png
```
