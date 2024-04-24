From: "sjcobb2022" <sjcobb2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Emulator not working on NixOS unstable
Date: Wed, 24 Apr 2024 09:06:14 +0000
Message-ID: <267176.c2074461466@nixpkgs.nixlore.dev>
In-Reply-To: <267176@nixpkgs.nixlore.dev>
References: <267176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267176#issuecomment-2074461466
X-GitHub-Login: sjcobb2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realize now that this is because I override QT_QPA_PLATFORM=wayland in my config. For those who have this variable set, it is necessary to override it.

You can do this with the previous solution, or something like `env -u QT_QPA_PLATFORM android-studio`
