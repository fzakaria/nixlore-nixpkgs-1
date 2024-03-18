From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde/plasma/systemsettings: add some dependencies
Date: Mon, 18 Mar 2024 03:44:58 +0000
Message-ID: <296619.c2002875370@nixpkgs.nixlore.dev>
In-Reply-To: <296619@nixpkgs.nixlore.dev>
References: <296619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296619#issuecomment-2002875370
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we do need to add `qtsvg` to all apps that need to render svg icons? We can add qtsvg as an optional dependency that can be overrided by users who don't use svg icons. Adding all dependencies needed is a more "nix" way.
> 
> Otherwise users outside plasma need to manually install qtsvg to global scope when they want to use custom svg icons (Maybe they don't want to use themes packaged by nixpkgs). 

The thing is, "all apps that need to render SVG icons" is just _all apps_. Every single one.
