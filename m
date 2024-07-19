From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geopandas: 0.14.4 -> 1.0.1
Date: Fri, 19 Jul 2024 18:48:05 +0000
Message-ID: <327871.r2188970046@nixpkgs.nixlore.dev>
In-Reply-To: <327871@nixpkgs.nixlore.dev>
References: <327871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327871#pullrequestreview-2188970046
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've checked that folium and osmnx build fine with this MR and the fixes about folium.

for momepy I don't know why it's failing, but I strongly suspect something due to changes in geos. As momepy is not even in stable branch, I guess we can move forward.

Reviewed-by: autra <autra@users.noreply.github.com>
