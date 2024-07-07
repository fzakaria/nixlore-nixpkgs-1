From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nv-codec-headers: recreate under by-name"
Date: Sun, 07 Jul 2024 13:10:11 +0000
Message-ID: <325242.c2212445733@nixpkgs.nixlore.dev>
In-Reply-To: <325242@nixpkgs.nixlore.dev>
References: <325242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325242#issuecomment-2212445733
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this `sources` defaulting to `./sources.nix`should be an overridable argument. Same for other bits to produce different variants (like `majorVersion`).
> 
> AFAIK, the only inputs should be packages defined in the package set, and if things get too fancy, they should live outside by-name, to avoid these sudden surprises.

Agree, this is too non-trivial to put in by-name.
