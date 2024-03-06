From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.cartogramR: added geos
Date: Wed, 06 Mar 2024 21:53:23 +0000
Message-ID: <293839.c1981868390@nixpkgs.nixlore.dev>
In-Reply-To: <293839@nixpkgs.nixlore.dev>
References: <293839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293839#issuecomment-1981868390
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lwgeom is in the Suggests of the original package. It's not needed for all functionality, but when I add it, there's no error. No explicit geos is needed (maybe lwgeom brings it with it?
`Linking to GEOS 3.12.1, GDAL 3.8.4, PROJ 9.3.1; sf_use_s2() is TRUE`
