From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyqt6: build QtPdf module, remove unused feature flags
Date: Tue, 08 Apr 2025 14:49:24 +0000
Message-ID: <397111.c2786712718@nixpkgs.nixlore.dev>
In-Reply-To: <397111@nixpkgs.nixlore.dev>
References: <397111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397111#issuecomment-2786712718
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, just a point of interest, some other qt modules that don't get pyqt'd: 

```
nix-store -l /nix/store/b00gf87lqzisj92dcsir083avn8zwzxw-python3.12-pyqt6-6.8.0.drv | grep Unknown
Project ERROR: Unknown module(s) in QT: designer
Project ERROR: Unknown module(s) in QT: help
Project ERROR: Unknown module(s) in QT: remoteobjects
Project ERROR: Unknown module(s) in QT: sensors
Project ERROR: Unknown module(s) in QT: bluetooth
Project ERROR: Unknown module(s) in QT: nfc
Project ERROR: Unknown module(s) in QT: texttospeech
Project ERROR: Unknown module(s) in QT: axcontainer
```
