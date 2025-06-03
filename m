From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: fix version in about page
Date: Tue, 03 Jun 2025 11:53:10 +0000
Message-ID: <411803.c2934884469@nixpkgs.nixlore.dev>
In-Reply-To: <411803@nixpkgs.nixlore.dev>
References: <411803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411803#issuecomment-2934884469
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no, this broke already :see_no_evil: Sorry!

https://hydra.nixos.org/build/299121462/nixlog/5

Seems jq and sponge aren't available in the patch phase anymore. What's the correct way to fix this?
