From: "gigamonster256" <gigamonster256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: Update darwin sdk version
Date: Mon, 23 Dec 2024 19:00:13 +0000
Message-ID: <361319.c2560169312@nixpkgs.nixlore.dev>
In-Reply-To: <361319@nixpkgs.nixlore.dev>
References: <361319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361319#issuecomment-2560169312
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ladybird/skia: fix skia dynamic linking
> 
> When multiple packages are affected, the commit syntax is `pkg1,pkg2: description` (with a comma).
> 
> Or better yet, first apply `skia: fix darwin dynamic linking`, then apply the ladybird patch, so you don't have to apply/revert the skia/ladybird part.

fixed
