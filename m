From: "kjkent" <kjkent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Emulator not working on NixOS unstable
Date: Fri, 07 Feb 2025 02:00:05 +0000
Message-ID: <267176.c2641748213@nixpkgs.nixlore.dev>
In-Reply-To: <267176@nixpkgs.nixlore.dev>
References: <267176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267176#issuecomment-2641748213
X-GitHub-Login: kjkent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this just now, it seems setting `QT_QPA_PLATFORM` is recommended for Wayland compatibility, but it's incompatible with Android Studio... +1 for the idea of a wrapper fix (unless wayland is entirely broken as an option for `QT_QPA_PLATFORM` ofc)
