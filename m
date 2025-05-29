From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron{-source,-bin,-chromedriver}: updates
Date: Thu, 29 May 2025 18:30:25 +0000
Message-ID: <410869.c2920234009@nixpkgs.nixlore.dev>
In-Reply-To: <410869@nixpkgs.nixlore.dev>
References: <410869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410869#issuecomment-2920234009
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that's an odd CI error 👀
> 
> Looks like Nix was... installed wrong? Or something?

Might be related to the fact that nixpkgs-vet is now running inside the nix sandbox. Might need some nix settings in there, too - in other cases we need some. Will check.
