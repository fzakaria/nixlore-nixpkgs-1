From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] rPackages.cartogramR: fixed build
Date: Tue, 05 Mar 2024 21:18:56 +0000
Message-ID: <292899.r1918153299@nixpkgs.nixlore.dev>
In-Reply-To: <292899@nixpkgs.nixlore.dev>
References: <292899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292899#pullrequestreview-1918153299
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. fftw.dev should go in packagesWithBuildinputs
2. Something is still missing. When I try to run the main package example, I get this error: `Error in residuals.cartogramR(object, type = "symmetric difference", center = "deformed_center") : 
  update GEOS (version >= 3.8.0 needed) OR install package lwgeom`
