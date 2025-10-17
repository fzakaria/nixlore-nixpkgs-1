From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traefik: Update and revamp module
Date: Fri, 17 Oct 2025 19:49:43 +0000
Message-ID: <363074.c3416894215@nixpkgs.nixlore.dev>
In-Reply-To: <363074@nixpkgs.nixlore.dev>
References: <363074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363074#issuecomment-3416894215
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto `wip-traefik-plugins`. Everything on my end should be good to go with the exception of text formatting - I'm not sure if things will render properly e.g. ``{option}`services.traefik.static.file` `` when thrown on the command line, or the formatting I've used in the option definitions. I'm not sure how to check that locally.
