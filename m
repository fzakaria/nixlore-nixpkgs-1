From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Settings button doesn't work in GSConnect extension interface (GNOME Extensions App)
Date: Sun, 15 Dec 2024 13:48:20 +0000
Message-ID: <363724.c2543881292@nixpkgs.nixlore.dev>
In-Reply-To: <363724@nixpkgs.nixlore.dev>
References: <363724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363724#issuecomment-2543881292
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did a `nix flake update` and a `nixos-rebuild switch`

That PR probably hasn't reached the `nixos-unstable` branch which you are probably using. See:

https://nixpk.gs/pr-tracker.html?pr=363911

Could you please verify that by building `gnomeExtensions.gsconnect` from the exact same Nixpkgs revision, and check the contents of `result/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/__nix-prepend-search-paths.js`?
