From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.plotly: disable checks on darwin, unbreak
Date: Thu, 10 Oct 2024 00:23:25 +0000
Message-ID: <347567.c2403661567@nixpkgs.nixlore.dev>
In-Reply-To: <347567@nixpkgs.nixlore.dev>
References: <347567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347567#issuecomment-2403661567
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> darwin derivation is now unchanged from before the checkphase was added

It looks like `orca` is the blocker (which has been deprecated in favor of `kaleido`). You'll need to set it up as an optional dependency.
