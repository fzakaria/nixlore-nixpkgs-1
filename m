From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: add snapper opts
Date: Tue, 02 Jul 2024 12:10:08 +0000
Message-ID: <321237.c2203001219@nixpkgs.nixlore.dev>
In-Reply-To: <321237@nixpkgs.nixlore.dev>
References: <321237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321237#issuecomment-2203001219
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How is it a breaking change ?
>
> By introducing a type check, you are restricting the set of possible allowed values. So if somebody has for example `TIMELINE_LIMIT_HOURLY = 5;` in their config this used to work but won't anymore.

So your scenario is, somebody may have right some values in their configuration nix file, that was completly useless, never written in their /etc/snapper/configs/<file> and for you it's a breaking change ?
That mean that adding any parameter is a breaking change ?
