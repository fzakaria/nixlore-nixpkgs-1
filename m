From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/obs-studio: init
Date: Tue, 23 Jan 2024 13:34:11 +0000
Message-ID: <282903.c1906068250@nixpkgs.nixlore.dev>
In-Reply-To: <282903@nixpkgs.nixlore.dev>
References: <282903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282903#issuecomment-1906068250
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the contribution. Looking at the code here, I'm not entirely convinced the module is worthwhile atm - usually I would expect a module to enable everything required for its package to work and possibly expose some config options; I don't see either here.
> 
> Maybe wrapOBS should just be publicised/documented?

This is a fair opinion. I could understand if this patch would get refused.
Any opinion @jb55, @fpletz, @MP2E, @materusPL, @SuperSandro2000 ?
