From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cosmic Terminal uses software rendering as opposied to GPU rendering
Date: Wed, 17 Jan 2024 14:23:29 +0000
Message-ID: <281423.c1895917673@nixpkgs.nixlore.dev>
In-Reply-To: <281423@nixpkgs.nixlore.dev>
References: <281423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281423#issuecomment-1895917673
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report @nonetrix ! I believe I see what you mean as well since I don't see it in `nvtop` either. 

EDIT: When running COSMIC Term on it's own from the debian packaging in Pop!_OS it does show up in `nvtop` so it is a confirmed issue with the Nix packaging.
