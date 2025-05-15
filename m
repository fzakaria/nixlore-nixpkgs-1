From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coulomb: init at 0.6.1
Date: Thu, 15 May 2025 12:18:42 +0000
Message-ID: <406870.c2883617553@nixpkgs.nixlore.dev>
In-Reply-To: <406870@nixpkgs.nixlore.dev>
References: <406870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406870#issuecomment-2883617553
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's saying "Could not load icon system-restart-symbolic". There are some other icons missing as well. The icon is in https://github.com/hamza-algohary/Coulomb/blob/main/app/src/main/resources/icons/vector/dark/system-restart-symbolic.svg

Also you've not installed desktop file https://github.com/hamza-algohary/Coulomb/blob/main/app/src/main/resources/io.github.hamza_algohary.Coulomb.desktop and icon https://github.com/hamza-algohary/Coulomb/blob/f13fff05e9075968956c565d2cf1652de5c32ada/app/src/main/resources/icons/vector/light/coulomb.svg (you may have to convert the icon like https://github.com/hamza-algohary/Coulomb/blob/f13fff05e9075968956c565d2cf1652de5c32ada/app/src/main/resources/icons/rasterize.sh#L16 but still output svg format for better hidpi display)
