From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Mon, 03 Mar 2025 15:53:57 +0000
Message-ID: <386167.c2694838668@nixpkgs.nixlore.dev>
In-Reply-To: <386167@nixpkgs.nixlore.dev>
References: <386167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386167#issuecomment-2694838668
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really follow what makes `MEDIA_ROOT` special? It does exactly what is outlined in the documentation, (Tandoor Recipe's) defaults to the relevant value for most setups, and one can easily set it to point somewhere else for their specific needs.
