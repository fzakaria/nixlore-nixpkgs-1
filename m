From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tailscale-derper: init
Date: Tue, 10 Dec 2024 05:05:13 +0000
Message-ID: <306533.c2530405607@nixpkgs.nixlore.dev>
In-Reply-To: <306533@nixpkgs.nixlore.dev>
References: <306533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306533#issuecomment-2530405607
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appreciate things working out of the box, but it would be preferable to wrap optional conditionals around the default use of a proxy. Not everyone uses nginx, and a warning about a missing cert for nginx is confusing if you're not using it.
