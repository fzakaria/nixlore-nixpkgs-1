From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add option "programs.kde-pim.enable"
Date: Wed, 27 Mar 2024 12:30:59 +0000
Message-ID: <299152.c2022650553@nixpkgs.nixlore.dev>
In-Reply-To: <299152@nixpkgs.nixlore.dev>
References: <299152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299152#issuecomment-2022650553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to myself:

We want to add an option named ``programs.kde-pim.enable`` that right now only set the following but maybe more or less. To be tested. For proper testing a full log out might be necessary.

```nix
environment.systemPackages = with pkgs.kdePackages; [ akonadi kdepim-runtime kmail-account-wizard ];
```
