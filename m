From: "drampelt" <drampelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ta-lib: 0.4.0 -> 0.6.2
Date: Mon, 17 Feb 2025 21:16:10 +0000
Message-ID: <370195.c2664087579@nixpkgs.nixlore.dev>
In-Reply-To: <370195@nixpkgs.nixlore.dev>
References: <370195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370195#issuecomment-2664087579
X-GitHub-Login: drampelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gam-phon I don't have access to a 64bit Mac.
> 
> Did you try if it works on darwin if you change the `meta.platforms`?

Would love to see mac support as well if possible! I haven't specifically tried changing `meta.platforms` in the package, but I've been using ta-lib in a project with `config.allowUnsupportedSystem = true;` on my aarch64 mac for a while now without issue
