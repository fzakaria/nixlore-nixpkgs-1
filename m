From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cctv-viewer
Date: Wed, 27 Mar 2024 17:43:36 +0000
Message-ID: <299402.c2023406286@nixpkgs.nixlore.dev>
In-Reply-To: <299402@nixpkgs.nixlore.dev>
References: <299402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299402#issuecomment-2023406286
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to package this and got a Qt module loading error, the same as in https://github.com/NixOS/nixpkgs/pull/235013
I'm not sure how to solve this exactly

The error:
```
QQmlApplicationEngine failed to load component
qrc:/src/RootWindow.qml:5:1: plugin cannot be loaded for module "QtQuick.Controls": Cannot protect module QtQuick.Controls 2 as it was never registered
```
