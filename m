From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: transcode
Date: Tue, 14 Jan 2025 05:05:06 +0000
Message-ID: <369573.c2589011606@nixpkgs.nixlore.dev>
In-Reply-To: <369573@nixpkgs.nixlore.dev>
References: <369573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369573#issuecomment-2589011606
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

transcode was removed from [kdePackages.k3b](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/kde/gear/k3b/default.nix#L25) dependencies in 17fa7779b07a7341adc07c1f00a7ad6d443925c1 (thx to @K900), now you don't need to override transcode to null. But I will not close with issue till this pr is resolved: #358364
