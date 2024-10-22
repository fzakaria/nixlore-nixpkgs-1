From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: add "nvidia" to services.xserver.videoDrivers
Date: Tue, 22 Oct 2024 06:31:56 +0000
Message-ID: <344174.c2428370011@nixpkgs.nixlore.dev>
In-Reply-To: <344174@nixpkgs.nixlore.dev>
References: <344174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344174#issuecomment-2428370011
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess you don't have to worry, since it looks like my gpu is not supported? so I am happy with disabling nvidia-container-toolkit

As far as the nvidia-container-toolkit is concerned, with https://github.com/NixOS/nixpkgs/pull/350339 at least now we'll notify users that it won't work unless the nvidia driver is present, given it was silently failing in your setup. Again, sorry for the graphical environment breakage!
