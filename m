From: "vishnu-prasad-kurupath" <vishnu-prasad-kurupath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium/Electron applications can no longer find libGL/etc.
Date: Tue, 26 Dec 2023 13:56:14 +0000
Message-ID: <269104.c1869563097@nixpkgs.nixlore.dev>
In-Reply-To: <269104@nixpkgs.nixlore.dev>
References: <269104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269104#issuecomment-1869563097
X-GitHub-Login: vishnu-prasad-kurupath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I have run into this issue with tidal-hifi on debian12 and nixpkgs (home-manager). I have tried adding the location of the libGL.so.1 to $LD_LIBRARY_PATH, but now I end up with failure to load canberra-gtk-module issue (I tried installing caberra-gtk  both via apt and nix). Can anyone help?
