From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picoscope: fails to open Fatal Unhandled Exception
Date: Sat, 16 Aug 2025 21:36:56 +0000
Message-ID: <423343.c3193919947@nixpkgs.nixlore.dev>
In-Reply-To: <423343@nixpkgs.nixlore.dev>
References: <423343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423343#issuecomment-3193919947
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Yeah we should probably add it to flake. I didn't do it, because I have this set in configuration.nix:
```
udev.extraRules = ''
SUBSYSTEM=="usb", ATTR{idVendor}=="0ce9", ATTR{idProduct}=="1020", TAG+="uaccess", MODE="0664", GROUP="plugdev"
'';
```
