From: "fisuri" <fisuri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rpi-imager: module "adwaita-dark" is not installed
Date: Mon, 16 Jun 2025 05:09:34 +0000
Message-ID: <416914.c2975121522@nixpkgs.nixlore.dev>
In-Reply-To: <416914@nixpkgs.nixlore.dev>
References: <416914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416914#issuecomment-2975121522
X-GitHub-Login: fisuri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the same mistake

```
❯ nix run nixpkgs-master#rpi-imager -- --version
rpi-imager version 1.9.4
Repository: https://downloads.raspberrypi.org/os_list_imagingutility_v4.json
```
```
❯ nix run nixpkgs-master#rpi-imager -- --debug
QQmlApplicationEngine failed to load component
qrc:/qt/qml/RpiImager/main.qml: module "adwaita-dark" is not installed
```
