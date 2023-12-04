From: "RGBCube" <RGBCube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-plus-icon-pack: init at unstable-2023-11-07
Date: Mon, 04 Dec 2023 20:54:57 +0000
Message-ID: <266188.c1839460798@nixpkgs.nixlore.dev>
In-Reply-To: <266188@nixpkgs.nixlore.dev>
References: <266188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266188#issuecomment-1839460798
X-GitHub-Login: RGBCube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is the breeze-icons necessary? gnome icons are already used
> 
> Not strictly. The `index.theme` file has the line:
> 
> ```
> Inherits=Breeze Dark, gnome, hicolor
> ```
> 
> That means that icons not provided by this theme will be taken first from Breeze Dark, then from gnome, then from hicolor, in that order. In other words, this theme inherits from them. Therefore those themes complement this one. If the parent themes are not installed, then some icons may not be found.
> 
> Then, for completeness of the icon set, we use to install also the parent themes.

Ah I see! thats fine then, only blockers to this PR is the changes suggested now then
