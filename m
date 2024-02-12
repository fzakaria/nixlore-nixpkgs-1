From: "acuteaura" <acuteaura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdiskmark: 3.0.0 -> 3.1.4
Date: Mon, 12 Feb 2024 16:57:51 +0000
Message-ID: <288153.c1939146400@nixpkgs.nixlore.dev>
In-Reply-To: <288153@nixpkgs.nixlore.dev>
References: <288153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288153#issuecomment-1939146400
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does look like the polkit/dbus requirement is hard in this version, I also couldn't start a bench even running it as root.

That service is referenced [here](https://github.com/JonMagon/KDiskMark/blob/master/CMakeLists.txt#L151) which the nix cmake infra for KDE should rewrite to $out [here](https://github.com/NixOS/nixpkgs/blob/a619a1ae3c64802c2694920a9b0f37de14f07414/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh#L37).
