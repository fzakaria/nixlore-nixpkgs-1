From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poac: 0.5.1 -> 0.10.1
Date: Sat, 30 Nov 2024 16:06:54 +0000
Message-ID: <342790.c2509019128@nixpkgs.nixlore.dev>
In-Reply-To: <342790@nixpkgs.nixlore.dev>
References: <342790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342790#issuecomment-2509019128
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would leave it as 1970-01-01. Alternatively you can hard code it in the nix file, with the expectation that you change it on every version bump. Random example https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/di/digital/package.nix#L9
