From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `imhex`: EGL: Library not found
Date: Mon, 18 Nov 2024 22:58:23 +0000
Message-ID: <356975.c2484311382@nixpkgs.nixlore.dev>
In-Reply-To: <356975@nixpkgs.nixlore.dev>
References: <356975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356975#issuecomment-2484311382
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah I'm hitting this aswell,
an easy workaround is to find a 'libglvnd' in the nix-store and set LD_LIBRARY_PATH
i.e. `LD_LIBRARY_PATH=/nix/store/wmm60qwckax108ffr8x1fm2xkzmm0vmh-libglvnd-1.7.0/lib/ && imhex`
