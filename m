From: "traxys" <traxys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fit-trackee: 0.7.22 -> 0.7.29
Date: Fri, 26 Jan 2024 21:01:04 +0000
Message-ID: <284053.c1912690413@nixpkgs.nixlore.dev>
In-Reply-To: <284053@nixpkgs.nixlore.dev>
References: <284053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284053#issuecomment-1912690413
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package already handles flask-sqlalchemy: https://github.com/NixOS/nixpkgs/blob/0cd43ad28b32af41ed28b791fb85f9d841d88bdb/pkgs/servers/geospatial/fit-trackee/default.nix#L13-L21

I think it comes through the dependency on `flask-migrate`. I can add it explicitely (I tested that the software is fully functional)
