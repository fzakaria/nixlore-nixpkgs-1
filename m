From: "niknetniko" <niknetniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM not localized when using Plasma 6
Date: Mon, 12 Aug 2024 12:12:31 +0000
Message-ID: <321520.c2283807148@nixpkgs.nixlore.dev>
In-Reply-To: <321520@nixpkgs.nixlore.dev>
References: <321520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321520#issuecomment-2283807148
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it reproduce if you run `sddm-greeter --test-mode` from your user environment?

It does not for me: when run like this, SDDM is fully localized.

I have tried both the Qt5 and Qt6 version, like this:

```console
# Qt6
nix shell nixpkgs#kdePackages.sddm
sddm-greeter-qt6 --test-mode
# Qt5
nix shell nixpkgs#libsForQt5.sddm
sddm-greeter --test-mode
```
