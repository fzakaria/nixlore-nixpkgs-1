From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.17.3 -> 3.18.2
Date: Wed, 21 May 2025 18:21:00 +0000
Message-ID: <408841.c2898847337@nixpkgs.nixlore.dev>
In-Reply-To: <408841@nixpkgs.nixlore.dev>
References: <408841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408841#issuecomment-2898847337
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I leave it up to you folks how to handle the integration at the nix distribution level.

Yes @jeffmccune if this had only been an idiosyncratic issue of a holos test, this would have just become a courtesy notice to consider for the future of holos or its nix derivation 
https://github.com/NixOS/nixpkgs/blob/2795c506fe8fb7b03c36ccb51f75b6df0ab2553f/pkgs/by-name/ho/holos/package.nix#L13
and not something that would have blocked merging the update to helm in nixpkgs. However, in this particular case, it seems to have provided a useful canary.

See also the response to the linked issues https://github.com/helm/helm/pull/30884 .
