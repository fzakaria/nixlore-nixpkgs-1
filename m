From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-mirror: init at 0.5.4
Date: Sat, 06 Jan 2024 00:00:35 +0000
Message-ID: <278162.c1879411600@nixpkgs.nixlore.dev>
In-Reply-To: <278162@nixpkgs.nixlore.dev>
References: <278162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278162#issuecomment-1879411600
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @arthsmn I think we will need to patch apt-mirror, otherwise its not very useful on nixos
> > ```
> > apt-mirror: can't open config file (/etc/apt/mirror.list) at ./results/apt-mirror/bin/apt-mirror line 318.
> > ```
> 
> How so?

we can patch apt-mirror to look for configuration file in $out/etc instead of /etc, AND/OR some mechanism to allow user to provide their own configuration file
