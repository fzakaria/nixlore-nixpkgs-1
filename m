From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 11 Feb 2024 15:49:09 +0000
Message-ID: <274052.c1937791147@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#issuecomment-1937791147
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And as an aside, it's bizarre to me that a packaging system that
> 
> > makes it trivial to share development and build environments for your projects
> 
> There seems to be an awful lot of going back and forth between the maintainer to make it palatable to Nix, when Nix should just be able to work with whatever is already there.

This is because we try to care about high quality packaging in Nixpkgs, taking into account various parameters, such as escaping subtleties.
