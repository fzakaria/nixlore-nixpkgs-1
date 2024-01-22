From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/obs-studio: init
Date: Mon, 22 Jan 2024 16:36:35 +0000
Message-ID: <282903.c1904381286@nixpkgs.nixlore.dev>
In-Reply-To: <282903@nixpkgs.nixlore.dev>
References: <282903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282903#issuecomment-1904381286
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the contribution. Looking at the code here, I'm not entirely convinced the module is worthwhile atm - usually I would expect a module to enable everything required for its package to work and possibly expose some config options; I don't see either here.

Maybe wrapOBS should just be publicised/documented?
