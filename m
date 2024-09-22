From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: klipper-firmware
Date: Sun, 22 Sep 2024 18:04:26 +0000
Message-ID: <343512.c2366897541@nixpkgs.nixlore.dev>
In-Reply-To: <343512@nixpkgs.nixlore.dev>
References: <343512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343512#issuecomment-2366897541
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
cp: cannot stat '/home/nicolas/printer_conf/avr.cfg': No such file or directory
```
Ohh... You probably use flakes and git, right?

Then stage the config.
