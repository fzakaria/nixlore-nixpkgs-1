From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pict-rs: Mark broken on darwin
Date: Wed, 06 Mar 2024 16:20:25 +0000
Message-ID: <293608.c1981251573@nixpkgs.nixlore.dev>
In-Reply-To: <293608@nixpkgs.nixlore.dev>
References: <293608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293608#issuecomment-1981251573
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then `meta.broken` shouldn't be unconditonally set to true, but only marked broken on that arch.
