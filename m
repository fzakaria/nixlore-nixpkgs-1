From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: feishin
Date: Sun, 07 Jan 2024 16:59:16 +0000
Message-ID: <262739.c1880112696@nixpkgs.nixlore.dev>
In-Reply-To: <262739@nixpkgs.nixlore.dev>
References: <262739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262739#issuecomment-1880112696
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the blank screen, try the following, in order, ensuring to fully quit the app between attempts:
* Delete the ~/.config/(whatever)/GPUCache folder, then running the app
* Run the app with `--disable-gpu`
* Unset `NIXOS_OZONE_WL` before running the app


In most cases, the first fix is enough for electron apps
