From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Sat, 13 Apr 2024 10:29:58 +0000
Message-ID: <302136.c2053605391@nixpkgs.nixlore.dev>
In-Reply-To: <302136@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#issuecomment-2053605391
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PatrickDaG I didn't do this because I believe that these configurations can vary quite a bit between different deployments and because I'm not sure whether nixos wants to privilege nginx over, say, caddy or apache. I know that a lot of projects setup nginx but I've not found it to be universal across web-apps.

And, of course, that also brings up the question of whether we should also setup mysql or postgres if the user sets that in the config.

However, if you believe strongly about this I'll add an nginx option as well.
