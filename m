From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: improve local peer authentication with default map
Date: Fri, 09 May 2025 09:07:54 +0000
Message-ID: <404315.r2827613808@nixpkgs.nixlore.dev>
In-Reply-To: <404315@nixpkgs.nixlore.dev>
References: <404315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404315#pullrequestreview-2827613808
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Admittedly, I kinda grew up with postgresql on NixOS, so I don't remember having actively touched this feature. Is there a reason we want this over the current state now that we're in agreement on #403645?

Also, what's the benefit of embedding this into the module over letting modules write their own map as Hydra does it?

Regarding

> This is annoying, because it might lead to conflicts with user defined rules.

I think what we do in there should we well-documented so people can spot conflicts like that. Additionally, it may be an option to do some RFC42-like stuff here?
