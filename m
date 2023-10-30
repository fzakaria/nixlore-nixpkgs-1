From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian does not work with Electron 25 with `NIXOS_OZONE_WL`
Date: Mon, 30 Oct 2023 13:20:38 +0000
Message-ID: <263764.c1785184655@nixpkgs.nixlore.dev>
In-Reply-To: <263764@nixpkgs.nixlore.dev>
References: <263764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263764#issuecomment-1785184655
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any chance we could somehow confirm whether this is the same bug as:
- https://github.com/NixOS/nixpkgs/issues/237978
  (I suppose if someone can repro w/ `vscodium` instead of `vscode`, they should be able to get debuginfo for `electron_25` from nixpkgs and compare the crashes in both cases)

On my end, I've had to start running them both via e.g. `env WAYLAND_DISPLAY= obsidian --disable-gpu`, so I'm worried all apps that eventually upgrade to Electron 25 will hit this *and* there might not be a fix for a while...

(**EDIT**: posted to https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1785186389 as well, apologies if that's confusing)
