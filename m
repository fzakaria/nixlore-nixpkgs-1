From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't create any project in UnityHub
Date: Mon, 07 Jul 2025 03:50:24 +0000
Message-ID: <419634.c3043396195@nixpkgs.nixlore.dev>
In-Reply-To: <419634@nixpkgs.nixlore.dev>
References: <419634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419634#issuecomment-3043396195
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose one should wait for #421740 to be merged perhaps before changing anything here? I was considering adding it to my recent PR but perhaps not... The unfortunate part is that it'll mark unityhub as insecure, but I don't see a way around that? Unless we're ok with doing the symlink i suppose
