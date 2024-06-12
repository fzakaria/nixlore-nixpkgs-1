From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/portunus: fix dex groupSearch
Date: Wed, 12 Jun 2024 23:01:35 +0000
Message-ID: <319130.c2164033199@nixpkgs.nixlore.dev>
In-Reply-To: <319130@nixpkgs.nixlore.dev>
References: <319130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319130#issuecomment-2164033199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I think I tested this with a cached session and we actually require a patch which I was trying to avoid...~~


🤦🏼 I accidentally dropped the groups scope in the request. Feeling so dumb right now.

Edit: This actually works in the current state and I just got overwhelmed by the complexity of oidc.
