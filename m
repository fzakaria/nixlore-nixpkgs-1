From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: remove dependencies on build time only dependencies
Date: Sat, 13 Sep 2025 19:26:54 +0000
Message-ID: <423266.c3288756219@nixpkgs.nixlore.dev>
In-Reply-To: <423266@nixpkgs.nixlore.dev>
References: <423266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423266#issuecomment-3288756219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I meant the `rm` in our Nix code, of the stuff in `lib/build`. Have you checked if we only need the `rm` and can get away w/o the patches?

That was basically a hack as I tried to combine 3 or so patches into one. I deployed this to my server with nextcloud and rssbridge and things worked and the runtime dependencies are gone.
