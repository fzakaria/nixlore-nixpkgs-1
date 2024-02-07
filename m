From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.sponsorblock: init at 0.5.0
Date: Wed, 07 Feb 2024 09:36:46 +0000
Message-ID: <286241.c1931643656@nixpkgs.nixlore.dev>
In-Reply-To: <286241@nixpkgs.nixlore.dev>
References: <286241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286241#issuecomment-1931643656
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * Tested basic functionality of all binary files (usually in `./result/bin/`)
> 
> can you please test to make sure this runs?

I am quite sure it runs.
I use my github branch as `flake.nix` input and use it in my `configuration.nix`. After running `nixos-rebuild switch` it build the kodi and kodi-ffmpeg from source, and also this addon is installed correctly.
I am quite new to nixos. May I ask how can I test it in a proper way as a developer rather than directly put it in `configuration.nix`? Thanks.
