From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloudPackages: add oidc_login
Date: Fri, 21 Jun 2024 10:20:44 +0000
Message-ID: <316928.r2132327602@nixpkgs.nixlore.dev>
In-Reply-To: <316928@nixpkgs.nixlore.dev>
References: <316928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316928#pullrequestreview-2132327602
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Found a small typo that prevents build. After fixing it locally I can successfully build with:
```
nix-build -A nextcloud27Packages.apps.oidc_login   
nix-build -A nextcloud28Packages.apps.oidc_login   
nix-build -A nextcloud29Packages.apps.oidc_login   
```
