From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keto: init at 0.13.0-alpha.0
Date: Wed, 08 May 2024 16:25:42 +0000
Message-ID: <310141.c2100952573@nixpkgs.nixlore.dev>
In-Reply-To: <310141@nixpkgs.nixlore.dev>
References: <310141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310141#issuecomment-2100952573
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkgs/by-name` automatically detects the package no need to add it to `pkgs/top-level/all-packages.nix`

When I remove it from all-packages, I'm getting an error: 
![image](https://github.com/NixOS/nixpkgs/assets/15896005/9f8fbec0-b32c-4d1e-a452-2706d30d39b3)
