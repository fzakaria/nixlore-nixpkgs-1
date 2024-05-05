From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: pass --verbose to starting keycloak
Date: Sun, 05 May 2024 00:50:21 +0000
Message-ID: <298508.c2094528539@nixpkgs.nixlore.dev>
In-Reply-To: <298508@nixpkgs.nixlore.dev>
References: <298508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298508#issuecomment-2094528539
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well that test is broken, but I didn't break it, and it breaks in the same place with and without my change (crucially, keycloak successfully starts which is the blast radius of this change). I am still very confident in my changes since I did test it against Keycloak 24 manually. Going to merge.
