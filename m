From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rqbit: 7.0.1 -> 8.0.0
Date: Tue, 14 Jan 2025 18:35:59 +0000
Message-ID: <372777.c2590833427@nixpkgs.nixlore.dev>
In-Reply-To: <372777@nixpkgs.nixlore.dev>
References: <372777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372777#issuecomment-2590833427
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do? When i changed the version and tried to built, only the hashes i changed were not identical anymore. And since it uses the version number from the top to fetch all the things it needs, i dont see why or even to what i would need to change those hashes.

yes you do, if you don't change the src hash, nix will download the old cached (7.0.1) version from the nix caches
