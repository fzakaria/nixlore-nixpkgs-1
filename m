From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.oidc: init at 0.2.0
Date: Sat, 03 May 2025 13:54:48 +0000
Message-ID: <403751.c2848638650@nixpkgs.nixlore.dev>
In-Reply-To: <403751@nixpkgs.nixlore.dev>
References: <403751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403751#issuecomment-2848638650
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there are so many people interested, i added all of us as maintainers :smile: 

> jose misses astring as a propagated build input.

@vbgl Seems like some other dependency introduces it as a` propagatedBuildInput` already. It builds without explicitly adding `astring`. Do you still want me to add it?
