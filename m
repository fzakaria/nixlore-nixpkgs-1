From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Emulator not working on NixOS unstable
Date: Wed, 24 Apr 2024 08:36:14 +0000
Message-ID: <267176.c2074400724@nixpkgs.nixlore.dev>
In-Reply-To: <267176@nixpkgs.nixlore.dev>
References: <267176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267176#issuecomment-2074400724
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For those running on wayland (hyprland for me), you will need to run `QT_QPA_PLATFORM=xcb android-studio` because the wayland qpa platform does not work.

maybe we can add something to wrapper to make this automatic, thoughts ? @sjcobb2022
