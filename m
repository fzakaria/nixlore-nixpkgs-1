From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: intel-undervolt
Date: Sat, 06 Apr 2024 16:43:36 +0000
Message-ID: <301938.c2041134892@nixpkgs.nixlore.dev>
In-Reply-To: <301938@nixpkgs.nixlore.dev>
References: <301938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301938#issuecomment-2041134892
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right.
> 
> The rule of thumb should be that if this a binary that us supposed to be able to operate as standalone, then ideally you package it like it can.
> 
> If this is a systemd service anyway, then making the configuration file in the systemd module is fine.
> 
> Looking briefly at the readme, it has a non systemd mode apparently.
> 
> My personal point of view is that working software is always better than perfect, so if you have something working that is not ideal, you can leave comments where things could be improved so someone can pick it up down the line.

I am using the make file which uses the non-systemd, should I package both? Also $out/etc is the best spot? Or just /etc?
