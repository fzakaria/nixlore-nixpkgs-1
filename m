From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: add realmFiles option
Date: Sun, 21 Jul 2024 20:02:31 +0000
Message-ID: <273833.c2241758221@nixpkgs.nixlore.dev>
In-Reply-To: <273833@nixpkgs.nixlore.dev>
References: <273833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273833#issuecomment-2241758221
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just thought about managing the realm files in /run/keycloak/... via systemd.tmpfiles? so if we remove one from the realmFiles option, it gets removed from the /run-directory too
