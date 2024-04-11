From: "YaroKasear" <YaroKasear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FZF missing /share/fzf.
Date: Thu, 11 Apr 2024 16:40:18 +0000
Message-ID: <303381.c2050094036@nixpkgs.nixlore.dev>
In-Reply-To: <303381@nixpkgs.nixlore.dev>
References: <303381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303381#issuecomment-2050094036
X-GitHub-Login: YaroKasear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I tried putting environment.pathsToLink = ["/usr/share/fzf"]; in my flake and it didn't actually link anything
> 
> fwiw `/share/fzf` w/o the `/usr` prefix.

Tried making that and it still didn't change anything.
