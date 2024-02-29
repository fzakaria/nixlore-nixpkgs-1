From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Thu, 29 Feb 2024 10:14:23 +0000
Message-ID: <286522.c1970817512@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1970817512
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay now settings does a coredump without any custom decorations due to `breeze-qt5` decorations.
```
фев 29 12:46:29 sunderPC systemsettings[7944]: kf.coreaddons: The plugin "/nix/store/wvvb3s3ham9i2rdi18hgxbkadjirggrq-breeze-qt5-5.27.10-bin/lib/qt-5.15.12/plugins/org.kde.kdecoration2/breezedecoration.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
```
I don't know why it is installed on my system, perhaps it is installed as dependency on some qt5 applications.
This is already making me worry and I do not know what to do with it, because I can't even select anything in the window decorations section, it makes coredump instantly
