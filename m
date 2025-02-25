From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/radarr,lidarr,readarr,whisparr,prowlarr: add settings option
Date: Tue, 25 Feb 2025 16:23:47 +0000
Message-ID: <384052.c2682565262@nixpkgs.nixlore.dev>
In-Reply-To: <384052@nixpkgs.nixlore.dev>
References: <384052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384052#issuecomment-2682565262
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Like mentioned, we could set an API key via the new options, and use curl to test the api.

Good point. There is the prometheus `exportarr-sonarr` test which did that in the Sonarr PR, though I believe it was reverted and not added back.
