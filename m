From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Contributors for catppucin, why cant you just agree on a default across packages?
Date: Mon, 25 Mar 2024 14:58:28 +0000
Message-ID: <298926.c2018201465@nixpkgs.nixlore.dev>
In-Reply-To: <298926@nixpkgs.nixlore.dev>
References: <298926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298926#issuecomment-2018201465
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> spelling 'flavor' and 'flavour',

Yes, upstream cannot even standardise which spelling they want to use (e.g. flavour in kde: https://github.com/catppuccin/kde/blob/main/install.sh#L51 vs flavor in gtk: https://github.com/catppuccin/gtk/blob/main/install.py#L17).

Sure we could consider diverging from upstream, but it'd be even more confusing for a new user to read the upstream code/docs and find that nixpkgs is doing something completely different!

> As for the capitalization, whatever upstream is doing now is ideal (hopefully lowercase!)

It's uppercase before 0.6.1, lowercase in 0.6.1, and uppercase again starting from 0.6.2 onwards.
