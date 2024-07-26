From: "1adept" <1adept@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.95.0 -> 0.96.0
Date: Fri, 26 Jul 2024 06:42:03 +0000
Message-ID: <329681.c2252079689@nixpkgs.nixlore.dev>
In-Reply-To: <329681@nixpkgs.nixlore.dev>
References: <329681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329681#issuecomment-2252079689
X-GitHub-Login: 1adept
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The change looks good, why did the nixpkgs review fail ? Ofborg is passing too, this looks good to me

It failed because i didn't update the plugins at first. I tried using `nix-update` to update the plugins but it apparently cannot update those because they inherit version from nushell and are therefore always "up to date".

With my latest push and correctly updated plugins it should work now
