From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: eval for pkgsStatic
Date: Wed, 11 Dec 2024 11:33:18 +0000
Message-ID: <361529.c2535641647@nixpkgs.nixlore.dev>
In-Reply-To: <361529@nixpkgs.nixlore.dev>
References: <361529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361529#issuecomment-2535641647
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `supportedSystems.nix` is also tied to what Hydra evals, so I believe this would increase Hydra eval time and job count by 25%. We could decouple GHA from Hydra platforms though, but I think for now we should focus on ensuring a smooth transition to GHA for the existing platform evals and relieving ofborg, before moving on to increase the scope
