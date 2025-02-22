From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/radarr,lidarr,readarr,whisparr,prowlarr: add settings option
Date: Sat, 22 Feb 2025 00:51:49 +0000
Message-ID: <384052.r2634540691@nixpkgs.nixlore.dev>
In-Reply-To: <384052@nixpkgs.nixlore.dev>
References: <384052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384052#pullrequestreview-2634540691
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this servarr directory, I feel it makes more sense to move the module files into it so they're all together.

As an added bonus, I'd suggest you could do a fairly simple nixos test which sets the API key and tries to hit the API with curl. I did something very similar in the autobrr PR I did a few days ago.
