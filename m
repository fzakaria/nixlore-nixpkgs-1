From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hy3: init at 0.32.0
Date: Wed, 08 Nov 2023 21:48:35 +0000
Message-ID: <265288.c1802733146@nixpkgs.nixlore.dev>
In-Reply-To: <265288@nixpkgs.nixlore.dev>
References: <265288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265288#issuecomment-1802733146
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > done
> 
> I meant generically for all plugins via the builder. It probably makes sense to say something like "Plugins can be installed via a [`plugin` entry in the hyprland config](https://wiki.hyprland.org/Plugins/Using-Plugins/#installing--using-plugins) or home manager.
> 
> > It would be nice to expose the mkHyprlandPlugin function, as it can be used for declaring plugins outside nixpkgs.
> 
> yeah this

changed for the description
