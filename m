From: "coonce" <coonce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: 1.9.2 -> 2.1.0
Date: Wed, 18 Dec 2024 17:26:06 +0000
Message-ID: <360844.c2551891902@nixpkgs.nixlore.dev>
In-Reply-To: <360844@nixpkgs.nixlore.dev>
References: <360844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360844#issuecomment-2551891902
X-GitHub-Login: coonce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about all the force-pushes. I've not done many PRs, so bear with me! :) I think rebasing on nixpkgs/master caused the non-fast-forward...

Anyway, the suggestions sound great - it would be nice to be able to run via command line as well. 

I added `configDir` and `dataDir` to match Jellyfin, but maybe Jellyseerr doesn't need both?
