From: "sbatial" <sbatial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitoxide: Install shell completions.
Date: Wed, 28 Feb 2024 17:17:43 +0000
Message-ID: <289330.c1969470787@nixpkgs.nixlore.dev>
In-Reply-To: <289330@nixpkgs.nixlore.dev>
References: <289330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289330#issuecomment-1969470787
X-GitHub-Login: sbatial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realised, that my commit b9c5c429f6d7169e48cf287cefd1afec57f38b18 contained more than just the move of the buildInputs.
I removed it again because the completions for `ein` are not available for gitoxide v0.33.0.

But [gitoxide v0.34.0](https://github.com/Byron/gitoxide/releases/tag/v0.34.0) contains completions for `ein` as well, so I'll open another PR after #291480 is merged which adds the completions for `ein`.
