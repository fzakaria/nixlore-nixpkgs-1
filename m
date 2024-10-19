From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-geoip: 20240912 -> 20241012
Date: Sat, 19 Oct 2024 13:04:00 +0000
Message-ID: <349762.c2423836461@nixpkgs.nixlore.dev>
In-Reply-To: <349762@nixpkgs.nixlore.dev>
References: <349762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349762#issuecomment-2423836461
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any reference to `clash-geoip` treewide. Shall we drop this in favor of the more liberally licensed `dbip-country-lite`? They are of the same compatible mmdb format.
