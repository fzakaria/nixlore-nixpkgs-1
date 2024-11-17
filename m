From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rss-bridge: refactor, adopt, add package option as well as option to use `caddy` instead of `nginx`
Date: Sun, 17 Nov 2024 15:48:46 +0000
Message-ID: <356516.r2441061108@nixpkgs.nixlore.dev>
In-Reply-To: <356516@nixpkgs.nixlore.dev>
References: <356516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356516#pullrequestreview-2441061108
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Great refactor! Adding a .package option and support for caddy are both great additions. I see you changed the environment variable generation slightly to add support for caddy.
I didn't test it, but looks good and you are running with it, so it should be fine XD

Reviewed-by: Mynacol <Mynacol@users.noreply.github.com>
