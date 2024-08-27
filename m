From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Tue, 27 Aug 2024 17:14:32 +0000
Message-ID: <287923.c2313112355@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2313112355
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fsnkty @Redhawk18 aren't both PR try to achieve the same thing no?
> qbittorent-nox is just headless qbittorent.
> It's named differently so you don't have to compile the GUI but apparently both PR are implementing the same service
> Correct me if I'm mistaken
> 
> 

yes both PR's create a service for qbit, difference afaict is this PR uses nix for configuration, their PR leaves it up to the user to do so manually
