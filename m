From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule: default to 1.24
Date: Mon, 17 Feb 2025 15:20:43 +0000
Message-ID: <381448.c2663425092@nixpkgs.nixlore.dev>
In-Reply-To: <381448@nixpkgs.nixlore.dev>
References: <381448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381448#issuecomment-2663425092
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 
> @katexochen doesn't go's "promise of compatibility" prevent exactly this? I'm curious about the cases where a go update can break a package build.
 
@RSWilli some projects rely on Go internals that are not part of the compatibility guarantee. Search for `buildGo122Module` in nixpkgs and switch it to `buildGo124Module` and you'll find some examples.
