From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FISH: not recognize programs.fish.enable when shell = pkgs.fish; is set to a different file
Date: Sat, 13 Jan 2024 14:35:07 +0000
Message-ID: <280726.c1890474784@nixpkgs.nixlore.dev>
In-Reply-To: <280726@nixpkgs.nixlore.dev>
References: <280726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280726#issuecomment-1890474784
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ./home-manager/shells/fish/default.nix

Oh. Do you mean outside `home-manager.users.${username} = { pkgs, ...}: {` block?
