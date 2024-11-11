From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: move to by-name
Date: Mon, 11 Nov 2024 12:54:16 +0000
Message-ID: <355086.c2468113339@nixpkgs.nixlore.dev>
In-Reply-To: <355086@nixpkgs.nixlore.dev>
References: <355086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355086#issuecomment-2468113339
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR currently only has the move to by-name and not the actual update, right?

Yes exactly, I am stuck on adapting the script after this change.
Basically, `nix-prefetch` does not seem to work with the new location of the invidious package derivation.
