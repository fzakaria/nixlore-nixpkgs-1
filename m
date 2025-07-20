From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-astronaut: module QtMultimedia is not installed
Date: Sun, 20 Jul 2025 01:35:20 +0000
Message-ID: <390251.c3092682329@nixpkgs.nixlore.dev>
In-Reply-To: <390251@nixpkgs.nixlore.dev>
References: <390251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390251#issuecomment-3092682329
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like I already default to the Qt6 SDDM.

I think the recommendation to set it explicitly was for people who don't use Plasma 6 because the default is still `plasma5Packages.sddm`. Ultimately you could `lib.mkForce` it if you want.

EDIT: this soon won't apply since plasma 5 is gone and presumably qt5 would follow.
